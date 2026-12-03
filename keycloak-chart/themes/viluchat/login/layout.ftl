<#macro page title>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="robots" content="noindex, nofollow">
  <title>${title} · ViLuChat</title>
  <link rel="icon" type="image/svg+xml" href="${url.resourcesPath}/img/logo.svg">
  <link rel="stylesheet" href="${url.resourcesPath}/css/viluchat.css">
  <script src="${url.resourcesPath}/js/password-toggle.js" defer></script>
</head>
<body>
  <aside class="brand">
    <img src="${url.resourcesPath}/img/logo.svg" alt="" width="96" height="96">
    <span>ViLuChat</span>
  </aside>

  <main>
    <div class="card">
      <#nested>
    </div>
  </main>
</body>
</html>
</#macro>

<#macro passwordToggle inputId>
<button type="button" data-toggles="${inputId}" aria-label="Show password" aria-pressed="false">
            <svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true">
              <path d="M2 12s3.500-7 10-7 10 7 10 7-3.500 7-10 7-10-7-10-7Z"/>
              <circle cx="12" cy="12" r="3"/>
            </svg>
</button>
</#macro>
