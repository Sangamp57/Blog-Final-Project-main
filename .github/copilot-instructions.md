<!-- .github/copilot-instructions.md
This file gives focused, repo-specific guidance to AI coding agents working on the
Blog-Final-Project Django app. Keep it concise and actionable.
-->

# Copilot instructions for Blog-Final-Project (Django)

Quick context
- Django 3.2 project in `simpleBlog1/` using SQLite (`db.sqlite3`).
- Two main apps: `blog/` (posts, categories, comments, profiles) and `members/` (auth, profiles, registration).
- Templates live in each app's `templates/` folder and a shared `templates/` directory at project root is configured in `settings.py`.
- Media is stored under `media/` and served in development via `simpleBlog1.urls` static helper.
- CKEditor is used for `Post.body` (see `blog/models.py`).

What to do first (developer workflows)
- Run the Django system checks and lightweight server locally to validate changes:
  - python manage.py check
  - python manage.py migrate
  - python manage.py runserver
- Tests: there are no dedicated tests in the repo, so changes should be validated by running the site and by exercising key flows (create/edit/delete posts, register/login, create profile, add comments, like posts).

Architecture and important patterns to know
- URL routing: `simpleBlog1/urls.py` includes `blog.urls` at root and `members.urls` under `members/`. Many views are class-based views (CBVs) in `blog/views.py` (ListView, DetailView, CreateView, UpdateView, DeleteView). Use those patterns when adding features.
- Models: `blog/models.py` defines Category, Profile, Post, Comment. Posts use `ManyToManyField(User)` for likes and `RichTextField` for body. When changing model fields, update the forms in `blog/forms.py` and templates that render those fields.
- Forms: ModelForms are used heavily (`blog/forms.py`, `members/forms.py`) with Bootstrap class attributes applied via widgets. Keep widget names and field ordering consistent with existing templates.
- Templates: Templates expect certain context keys added in views (for example `cat_menu` in `HomeView.get_context_data`) — preserve these keys when refactoring. Templates reference urls by name (e.g., `article-detail`, `add_comment`, `like_post`) — keep URL names stable.

Conventions and gotchas (project-specific)
- Category choices in `blog/forms.py` are built at import time from the DB (Category.objects...) — this will fail during migrations or in environments where the DB isn't initialized. If adding new CLI commands or tests, prefer computing choices at runtime or handle empty DB safely.
- `Post.author` is passed as a hidden input in the `PostForm` widget (see `'id':'elder'` + hidden input). Don't rely on the form to set the author from request.user unless intentionally changing behavior; typical pattern in this project assigns `author` via form or view logic.
- `get_absolute_url` for models returns `reverse('home')` — many views rely on redirecting to home after form success. Keep this behavior if you don't want to change redirect flow.
- Static & media: `STATICFILES_DIRS` and `MEDIA_ROOT` are set in `simpleBlog1/settings.py`. During development `runserver` serves media; in production these must be served by a proper static/media server.

Integration points and external deps
- CKEditor: ensure `django-ckeditor` is installed when running locally (installed apps contains `'ckeditor'`). If adding rich text logic, use `RichTextField` conventions already present.
- Uses built-in Django auth for registration/login with `members` providing custom forms and profile handling. Password change uses a custom `PasswordChangingForm`.

Where to look when you have a change
- Routing and top-level includes: `simpleBlog1/urls.py`.
- Blog data model and domain rules: `blog/models.py` and `blog/forms.py`.
- Views and page flows: `blog/views.py` (HomeView, ArticleDetailView, AddPostView, AddCommentView, LikeView). Examples:
  - Like flow: `LikeView` toggles membership of `post.likes` and redirects to `article-detail`.
  - Comment creation: `AddCommentView.form_valid` sets `form.instance.post_id = self.kwargs['pk']` before saving.
- Templates: `blog/templates/*.html` and `members/templates/registration/*.html` — they assume Bootstrap classes and specific form field names.

Editing guidance for AI agents
- Preserve URL name stability. If you must rename a URL, update all template references and `reverse()` calls.
- Avoid executing DB queries at module import time (see `choices = Category.objects...` in `blog/forms.py`). If you must, add a guard for migrations/test environments.
- When adding tests, prefer functional tests that exercise the main user flows (create post, edit post, add comment, like post, register user, create profile).

Examples to cite in PRs
- Use `AddCommentView` pattern when creating child objects (set foreign key from kwargs then call super()).
- Use `HomeView.get_context_data` pattern to inject `cat_menu` into many pages.

If something is unclear
- Ask for where the change should redirect (many actions return to `home`) or whether author assignment should move from the hidden widget to view logic.

End of file
