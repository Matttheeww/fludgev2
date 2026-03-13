<body class="app header-fixed sidebar-fixed aside-menu-fixed sidebar-lg-show">
<header class="app-header navbar">
    <button class="navbar-toggler sidebar-toggler d-lg-none mr-auto" type="button" data-toggle="sidebar-show">
        <span class="navbar-toggler-icon"></span>
    </button>
    <a class="navbar-brand" href="#">
        <img class="navbar-brand-full" src="/core/assets/images/logo-medium.png" height="41" alt="Logo">
        <img class="navbar-brand-minimized" src="/core/assets/images/logo-l.png" width="30" height="30" alt="Logo">
    </a>
    <button class="navbar-toggler sidebar-toggler d-md-down-none" type="button" data-toggle="sidebar-lg-show">
        <span class="navbar-toggler-icon"></span>
    </button>
    <ul class="nav navbar-nav d-md-down-none">
        <!--        <li class="nav-item px-3">-->
        <!--            <a class="nav-link" href="/">-->
        <!--                <i class="fa fa-2x fa-home"></i>-->
        <!--            </a>-->
        <!--        </li>-->
        <!--        <li class="nav-item px-3">-->
        <!--            <a class="nav-link" href="#">Users</a>-->
        <!--        </li>-->
        <!--        <li class="nav-item px-3">-->
        <!--            <a class="nav-link" href="#">Settings</a>-->
        <!--        </li>-->
    </ul>
    <ul class="nav navbar-nav ml-auto">
        <span class="badge badge-primary">$Username</span>
        <li class="nav-item dropdown">
            <a class="nav-link nav-link" data-toggle="dropdown" href="#" role="button" aria-haspopup="true" aria-expanded="false">
                <img src="https://www.habbo.com/habbo-imaging/avatarimage?figure=<?php echo Users::$Session->GetFromDb('look'); ?>&direction=2&head_direction=3&action&size=m&gesture=sml&headonly=1" />
            </a>
            <div class="dropdown-menu dropdown-menu-right">
                <div class="dropdown-header text-center">
                    <strong>Settings</strong>
                </div>
                <div class="divider"></div>
                <a class="dropdown-item" href="/ase/logout">
                    <i class="fa fa-lock"></i> Lock
                </a>
            </div>
        </li>
    </ul>
    <li class="nav-link">

    </li>
</header>
<div class="app-body">
    <div class="sidebar">
        <nav class="sidebar-nav">
            <ul class="nav">
                <li class="nav-item">
                    <a class="nav-link" href="/ase/dashboard">
                        <i class="nav-icon fa fa-home"></i> Dashboard
                        <!--<span class="badge badge-info">NEW</span>-->
                    </a>
                </li>
                <?php if (Users::SessionHasRank(6)) { ?>
                <li class="nav-title">eXpert</li>

                <li class="nav-item">
                    <a class="nav-link" href="/ase/news">
                        <i class="nav-icon far fa-newspaper"></i> News list
                        <span class="badge badge-success"><?php echo CMS::$SQL->Query("SELECT id FROM cms_news")->num_rows; ?></span>
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="/ase/badge/add">
                        <i class="nav-icon fa fa-plus"></i> Add badge
                    </a>
                </li>
                <?php } ?>
                <?php if (Users::SessionHasRank(8)) { ?>
                <li class="nav-title">Moderator</li>
                <li class="nav-item">
                    <a class="nav-link" href="/ase/users/banned">
                        <i class="nav-icon fa fa-ban"></i> Ban list
                        <span class="badge badge-danger"><?php echo CMS::$SQL->Query("SELECT id FROM bans")->num_rows; ?></span>
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/ase/logs/room">
                        <i class="nav-icon fa fa-comments"></i> Room chatlogs
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/ase/logs/private">
                        <i class="nav-icon fa fa-comments"></i> Private chatlogs
                    </a>
                </li>
                <?php } ?>
                <?php if (Users::SessionHasRank(9)) { ?>
                <li class="nav-title">Community Manager</li>
                <li class="nav-item">
                    <a class="nav-link" href="#">
                        <i class="nav-icon fa fa-user-plus"></i> User Of The Week
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/ase/users">
                        <i class="nav-icon fa fa-users"></i> Users
                        <span class="badge badge-primary"><?php echo CMS::$SQL->Query("SELECT id FROM users")->num_rows; ?></span>
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/ase/logs/commands">
                        <i class="nav-icon fa fa-history"></i> Command logs
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/ase/applications">
                        <i class="nav-icon fa fa-envelope"></i> Applications
                        <span class="badge badge-light"><?php echo CMS::$SQL->Query("SELECT id FROM applications")->num_rows; ?></span>
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/ase/feedback">
                        <i class="nav-icon fa fa-envelope"></i> Feedback
                        <span class="badge badge-light"><?php echo CMS::$SQL->Query("SELECT id FROM feedback")->num_rows; ?></span>
                    </a>
                </li>
                <?php } ?>
                <?php if (Users::SessionHasRank(10)) { ?>
                    <li class="nav-title">Hotel Manager</li>
                    <li class="nav-item">
                        <a class="nav-link" href="/ase/catalogue/furni/add">
                            <i class="nav-icon fa fa-plus"></i> Add furniture
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/ase/catalogue">
                            <i class="nav-icon fa fa-shopping-cart"></i> Catalogue
                        </a>
                    </li>
                <?php } ?>
                <?php if (Users::SessionHasRank(11)) { ?>
                <li class="nav-title">Developer</li>
                <li class="nav-item">
                    <a class="nav-link" href="/ase/logs/ase">
                        <i class="nav-icon fa fa-history"></i> ASE logs
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/ase/permissions">
                        <i class="nav-icon fa fa-check"></i> Permissions
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/ase/system">
                        <i class="nav-icon fa fa-terminal"></i> System tools
                    </a>
                </li>
                <?php } ?>
            </ul>
        </nav>
        <button class="sidebar-minimizer brand-minimizer" type="button"></button>
    </div>
    <main class="main">