from django.shortcuts import redirect
from django.contrib import messages

def profile_required(view_func):
    def wrapper(request, *args, **kwargs):
        if not hasattr(request.user, "profile"):
            messages.info(
                request,
                "To publish content, you first need create a profile"
            )
            return redirect("create_profile_page")
        return view_func(request, *args, **kwargs)
    return wrapper
