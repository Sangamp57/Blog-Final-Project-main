from django.shortcuts import render, get_object_or_404, redirect
from django.urls import reverse_lazy, reverse
from django.views.generic import ListView, DetailView, CreateView, UpdateView, DeleteView
from .models import Post, Category, Comment
from .forms import PostForm, EditForm, CommentForm, EditCommunityForm
from django.http import HttpResponseRedirect
from django.utils.html import strip_tags
import html
from django.contrib.auth.models import User
from django.db.models import Q, Count
from django.http import JsonResponse
from django.views.decorators.http import require_POST
from django.template.loader import render_to_string
from django.utils.decorators import method_decorator
from django.contrib.auth.decorators import login_required
from .decorators import profile_required
from django.contrib import messages 
from .models import Community 
from .models import Post, Community
from .forms import PostForm
# Create your views here.

#def home(request):
#    return render(request, 'home.html', {})

@require_POST
def LikeView(request, pk):
    if not request.user.is_authenticated:
        return JsonResponse({'error': 'unauthorized'}, status=401)

    post = get_object_or_404(Post, id=pk)

    if post.likes.filter(id=request.user.id).exists():
        post.likes.remove(request.user)
        liked = False
    else:
        post.likes.add(request.user)
        liked = True

    return JsonResponse({
        'liked': liked,
        'likes_count': post.likes.count()
    })


class HomeView(ListView):
    model = Post
    template_name = 'home.html'
    ordering = ['-post_date']
    
    def get_queryset(self):
        if self.request.user.is_authenticated:
            return Post.objects.filter(
                Q(community__isnull=True) | Q(community__members=self.request.user)
            ).distinct()
        else:
            return Post.objects.filter(community__isnull=True)
        
    def get_context_data(self, *args, **kwargs):
        # 1. ALWAYS do this first to create the context dictionary
        context = super(HomeView, self).get_context_data(*args, **kwargs)
        
        # 2. Now you can safely add things to it
        from .models import Community, Category
        context["all_communities"] = Community.objects.all()
        context["cat_menu"] = Category.objects.all()
        
        return context

def CategoryListView(request):
    cat_menu_list = Category.objects.all()
    return render(request, 'category_list.html', {'cat_menu_list':cat_menu_list})

def CategoryView(request, cats):
    category_posts = Post.objects.filter(category=cats.replace('-', ' '))
    return render(request, 'categories.html', {'cats':cats.title().replace('-', ' '), 'category_posts':category_posts})

class ArticleDetailView(DetailView):
    model = Post
    template_name = 'article_details.html'

    def get_context_data(self, *args, **kwargs):
        cat_menu = Category.objects.all()
        context = super(ArticleDetailView, self).get_context_data(*args, **kwargs)

        stuff = get_object_or_404(Post, id=self.kwargs['pk'])
        total_likes = stuff.total_likes()

        liked = False
        if stuff.likes.filter(id=self.request.user.id).exists():
            liked = True

        context["cat_menu"] = cat_menu
        context["total_likes"] = total_likes
        context["liked"] = liked

        post = self.get_object()
        author = post.author

        # Articles récents du même auteur (exclut l'article actuel)
        context['recent_posts'] = Post.objects.filter(
            author=author
        ).exclude(id=post.id).order_by('-post_date')[:5]
        return context

@method_decorator(login_required, name='dispatch')
@method_decorator(profile_required, name='dispatch')
class AddPostView(CreateView):
    model = Post
    form_class = PostForm  # Replace 'fields' with this
    template_name = 'add_post.html'

    def form_valid(self, form):
        form.instance.author = self.request.user 
        return super().form_valid(form)

class AddCommentView(CreateView):
    model = Comment
    form_class = CommentForm
    template_name = 'add_comment.html'
    # fields = '__all__'
    def form_valid(self, form):
        form.instance.post_id = self.kwargs['pk']
        return super().form_valid(form)

    success_url = reverse_lazy('home')

@method_decorator(login_required, name='dispatch')
@method_decorator(profile_required, name='dispatch')
class AddCategoryView(CreateView):
    model = Category
    #form_class = PostForm
    template_name = 'add_category.html'
    fields = '__all__'

@method_decorator(login_required, name='dispatch')
@method_decorator(profile_required, name='dispatch')
class UpdatePostView(UpdateView):
    model = Post
    form_class = EditForm
    template_name = 'update_post.html'
    #fields = ['title', 'title_tag', 'body']

@method_decorator(login_required, name='dispatch')
@method_decorator(profile_required, name='dispatch')
class CommunityHubView(DetailView):
    model = Community
    template_name = 'community_hub.html'
    context_object_name = 'community'

    def get_context_data(self, **kwargs):
        # 1. Get the basic community data (name, description, etc.)
        context = super().get_context_data(**kwargs)
        
        # 'self.object' is the current community found by the ID in the URL
        context['posts'] = Post.objects.filter(community=self.object).order_by('-post_date')
        
        return context
class DeletePostView(DeleteView):
    model = Post
    template_name = 'delete_post.html'
    success_url = reverse_lazy('home')

def search_posts(request):
    query = request.GET.get('q', '').strip()
    result_type = request.GET.get('type', 'posts')

    posts = Post.objects.none()
    authors = User.objects.none()

    if query:
        # Search for authors
        if result_type == 'authors':
            authors = (
                User.objects
                .filter(
                    Q(username__icontains=query) |
                    Q(first_name__icontains=query) |
                    Q(last_name__icontains=query),
                    profile__isnull=False
                )
                .annotate(posts_count=Count('post_set'))
                .distinct()
            )

        #search for categories
        elif result_type == 'categories':
            posts = Post.objects.filter(
                category__icontains=query
            )

        # Search for posts
        else:
            posts = Post.objects.filter(
                Q(title__icontains=query) |
                Q(body__icontains=query) |
                Q(category__icontains=query) |
                Q(author__username__icontains=query) |
                Q(author__first_name__icontains=query) |
                Q(author__last_name__icontains=query)
                #Q(snippet__icontains=query)
            )

    return render(request, 'search_results.html', {
        'query': query,
        'posts': posts,
        'authors': authors,
        'result_type': result_type,
    })
@login_required
def create_community(request):
    # Check if user already owns a community (OneToOne constraint)
    existing_community = Community.objects.filter(owner=request.user).first()
    
    if request.method == "POST":
        if existing_community:
            messages.error(request, "You already own a community!")
            return redirect('home')
        
        name = request.POST.get('name')
        description = request.POST.get('description')
        
        # Create community (join_code is auto-generated in models.py)
        new_community = Community.objects.create(
            name=name,
            description=description,
            owner=request.user
        )
        # Add owner to the members list automatically
        new_community.members.add(request.user)
        
        messages.success(request, f"Community '{name}' created successfully!")
        return redirect('my_community')

    return render(request, 'create_community.html', {'existing_community': existing_community})

@login_required
def join_community(request):
    if request.method == "POST":
        # .strip().upper() handles accidental spaces or lowercase typing
        code = request.POST.get('join_code').strip().upper()
        community = Community.objects.filter(join_code=code).first()
        
        if community:
            if request.user in community.members.all():
                messages.info(request, "You are already a member of this community.")
                return redirect('community-hub', pk=community.pk)
            else:
                community.members.add(request.user)
                messages.success(request, f"You have joined {community.name}!")
               
                return redirect('community-hub', pk=community.pk)
        else:
            messages.error(request, "Invalid code. Please check and try again.")
            
    return render(request, 'join_community.html')

@login_required
def my_community(request):
    # Get the community the user owns
    owned_community = Community.objects.filter(owner=request.user).first()
    # Get all communities the user has joined
    joined_communities = request.user.joined_communities.all()
    
    return render(request, 'my_community.html', {
        'owned_community': owned_community,
        'joined_communities': joined_communities
    })
@login_required
def delete_community(request, pk):
    community = get_object_or_404(Community, pk=pk)
    # Only the owner can delete
    if request.user == community.owner:
        community.delete()
        messages.success(request, "Community deleted successfully.")
    else:
        messages.error(request, "You don't have permission to delete this hub.")
    return redirect('home')

@login_required
def kick_member(request, community_pk, user_pk):
    community = get_object_or_404(Community, pk=community_pk)
    user_to_kick = get_object_or_404(User, pk=user_pk)
    
    if request.user == community.owner:
        if user_to_kick != community.owner:
            community.members.remove(user_to_kick)
            messages.success(request, f"{user_to_kick.username} has been removed.")
        else:
            messages.error(request, "You cannot kick yourself.")
    return redirect('community-hub', pk=community_pk)

class UpdateCommunityView(UpdateView):
    model = Community
    form_class = EditCommunityForm
    template_name = 'update_community.html'
    
    def get_queryset(self):
        # Only allow the owner to edit their own community
        return self.model.objects.filter(owner=self.request.user)

    def get_success_url(self):
        return reverse_lazy('community-hub', kwargs={'pk': self.object.pk})