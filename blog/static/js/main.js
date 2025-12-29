// Sidebar toggle
const sidebar = document.getElementById('sidebar');
const overlay = document.getElementById('sidebarOverlay');
const toggleBtn = document.getElementById('sidebarToggle');
const closeBtn = document.getElementById('sidebarClose');

toggleBtn.addEventListener('click', () => {
  sidebar.classList.add('active');
  overlay.classList.add('active');
});

closeBtn.addEventListener('click', () => {
  sidebar.classList.remove('active');
  overlay.classList.remove('active');
});

overlay.addEventListener('click', () => {
  sidebar.classList.remove('active');
  overlay.classList.remove('active');
});


// Responsive dropdown for small screens
document.addEventListener('DOMContentLoaded', function () {
  const notifications = document.getElementById('navNotifications');
  const createPost = document.getElementById('navCreatePost');

  const dropdownNotifications = document.getElementById('dropdownNotifications');
  const dropdownPost = document.getElementById('dropdownPost');

  function updateDropdown() {
    const width = window.innerWidth;

    if (width < 992) { // petit écran
      if (notifications) notifications.classList.add('d-none');
      if (createPost) createPost.classList.add('d-none');

      dropdownNotifications.classList.remove('d-none');
      dropdownPost.classList.remove('d-none');
    } else { // grand écran
      if (notifications) notifications.classList.remove('d-none');
      if (createPost) createPost.classList.remove('d-none');

      dropdownNotifications.classList.add('d-none');
      dropdownPost.classList.add('d-none');
    }
  }

  // Initial call
  updateDropdown();

  // Update on resize
  window.addEventListener('resize', updateDropdown);
});

//Pour ajax (sans recharge)
document.addEventListener('DOMContentLoaded', () => {
  const likeBtn = document.getElementById('likeBtn')
  if (!likeBtn) return

  likeBtn.addEventListener('click', () => {
    const postId = likeBtn.dataset.postId

    fetch(`/like/${postId}`, {
      method: 'POST',
      headers: {
        'X-CSRFToken': getCookie('csrftoken'),
      }
    })
    .then(res => res.json())
    .then(data => {
      const icon = document.getElementById('likeIcon')
      const count = document.getElementById('likeCount')

      if (data.liked) {
        icon.classList.remove('fa-regular', 'text-secondary')
        icon.classList.add('fa-solid', 'text-danger')
      } else {
        icon.classList.remove('fa-solid', 'text-danger')
        icon.classList.add('fa-regular', 'text-secondary')
      }

      count.textContent = data.likes_count
    })
  })
})

function getCookie(name) {
  let cookieValue = null
  if (document.cookie && document.cookie !== '') {
    document.cookie.split(';').forEach(cookie => {
      cookie = cookie.trim()
      if (cookie.startsWith(name + '=')) {
        cookieValue = decodeURIComponent(cookie.substring(name.length + 1))
      }
    })
  }
  return cookieValue
}

// Modal for creating post without profile
document.addEventListener('DOMContentLoaded', function() {
    const createPostBtns = document.querySelectorAll('#navCreatePost, #sidebarAddPostBtn');
    createPostBtns.forEach(btn => {
        if (btn) {
            btn.addEventListener('click', function(e) {
                if (this.getAttribute('href') === '#') {
                    e.preventDefault();
                    const myModal = new bootstrap.Modal(document.getElementById('noProfileModal'));
                    myModal.show();
                }
            });
        }
    });
});


/*
document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form[action*="search"]')
  const resultsBox = document.getElementById('searchResults')

  if (!form || !resultsBox) return

  form.addEventListener('submit', async (e) => {
    e.preventDefault()

    const formData = new FormData(form)
    const queryString = new URLSearchParams(formData).toString()

    const response = await fetch(
      `${form.action}?${queryString}`,
      {
        headers: {
          'X-Requested-With': 'XMLHttpRequest'
        }
      }
    )

    const data = await response.json()
    resultsBox.innerHTML = data.html
  })
})*/ //Ajax search - désactivé pour l'instant