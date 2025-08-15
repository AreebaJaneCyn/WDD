<aside id="layout-menu" class="layout-menu menu-vertical menu bg-menu-theme">
    <div class="app-brand demo">
        <a href="{{route('admin.dashboard')}}" class="app-brand-link">
          <span class="app-brand-logo demo">
            <img src="{{asset('images/logo.png')}}" width="200" height="60">
          </span>
        </a>

        <a href="javascript:void(0);" class="layout-menu-toggle menu-link text-large ms-auto d-block d-xl-none">
            <i class="bx bx-chevron-left bx-sm align-middle"></i>
        </a>
    </div>

    <div class="menu-inner-shadow"></div>

    <ul class="menu-inner py-1">
        <!-- Dashboard -->
        <li class="menu-item @if(request()->route()->getName() == 'admin.dashboard') active @endif">
            <a href="{{route('admin.dashboard')}}" class="menu-link">
                <i class="menu-icon tf-icons bx bx-home-circle"></i>
                <div data-i18n="Analytics">Dashboard</div>
            </a>
        </li>

{{--        <li class="menu-item">--}}
{{--            <a href="#" class="menu-link">--}}
{{--                <i class="menu-icon tf-icons bx bx-collection"></i>--}}
{{--                <div data-i18n="Basic">Claims</div>--}}
{{--            </a>--}}
{{--        </li>--}}

        <li class="menu-item @if(request()->route()->getName() == 'admin.users') active @endif">
            <a href="{{route('admin.users')}}" class="menu-link">
                <i class="menu-icon tf-icons bx bx-user"></i>
                <div data-i18n="Basic">Users</div>
            </a>
        </li>

        <li class="menu-item @if(request()->route()->getName() == 'admin.manufacturers') active @endif">
            <a href="{{route('admin.manufacturers')}}" class="menu-link">
                <i class="menu-icon tf-icons bx bx-area"></i>
                <div data-i18n="Basic">Manufacturers</div>
            </a>
        </li>

        <li class="menu-item @if(request()->route()->getName() == 'admin.payments') active @endif">
            <a href="{{route('admin.payments')}}" class="menu-link">
                <i class="menu-icon tf-icons bx bx-dollar"></i>
                <div data-i18n="Basic">Payments</div>
            </a>
        </li>

        <li class="menu-item @if(request()->route()->getName() == 'admin.supportQueries') active @endif">
            <a href="{{route('admin.supportQueries')}}" class="menu-link">
                <i class="menu-icon tf-icons bx bx-area"></i>
                <div data-i18n="Basic">Support Queries</div>
            </a>
        </li>

    </ul>
</aside>