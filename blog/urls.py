from django.urls import path 
from . import views
from .views import (
    HomeView, ArticleDetailView, AddPostView, UpdatePostView, 
    DeletePostView, AddCategoryView, CategoryView, CategoryListView, 
    LikeView, AddCommentView, CommunityHubView
)
urlpatterns = [
    #path('', views.home, name="home"),
    path('', HomeView.as_view(), name="home"),
    path('article/<int:pk>', ArticleDetailView.as_view(), name="article-detail"),
    path('add_post/', AddPostView.as_view(), name="add_post"),
    path('add_category/', AddCategoryView.as_view(), name="add_category"),
    path('article/edit/<int:pk>', UpdatePostView.as_view(), name='update_post'),
    path('article/<int:pk>/remove', DeletePostView.as_view(), name='delete_post'),
    path('category/<str:cats>/', CategoryView, name='category'),
    path('category-list/', CategoryListView, name='category-list'),
    path('like/<int:pk>', LikeView, name='like_post'),
    path('article/<int:pk>/comment/', AddCommentView.as_view(), name="add_comment"),
    path('search/', views.search_posts, name='search_posts'),
    path('create-community/', views.create_community, name='create_community'),
    path('join-community/', views.join_community, name='join_community'),
    path('my-community/', views.my_community, name='my_community'),
    path('community/<int:pk>/', CommunityHubView.as_view(), name='community-hub'),
    path('community/delete/<int:pk>/', views.delete_community, name='delete_community'),
    path('community/<int:community_pk>/kick/<int:user_pk>/', views.kick_member, name='kick_member'),
    path('community/edit/<int:pk>/', views.UpdateCommunityView.as_view(), name='update_community'),
]