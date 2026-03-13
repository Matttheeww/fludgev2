<div id="header">
    <div class="container">
        <div class="left">
            <a href="/"><div class="logo"></div></a>
        </div>
        <div class="right">
            <a href="/client" target="_blank" class="d-none d-md-block hotel-button header">
                <span class="hotel-button__text">Open $Sitename Hotel</span>
            </a>
<!--                    <a href="/client" target="_blank" class="d-none d-md-block hotel-button-danger header" data-toggle="modal" data-target="#offline">-->
<!--                        <span class="hotel-button-danger__text">$Sitename is offline!</span>-->
<!--                    </a>-->
        </div>
        <div class="clearfix"></div>
    </div>
</div>

<nav class="navbar navbar-expand-lg navbar-light bg-white custom-nav ">
    <div class="container">
        <a class="navbar-brand" href="/">
            <div class="nav-me">
                <?php if(Users::SessionHasRank(1)) { ?>
                    <img class="nav-me-img" src="https://www.habbo.com/habbo-imaging/avatarimage?figure=<?php echo Users::$Session->GetFromDb('look'); ?>&direction=2&head_direction=3&action&size=m&gesture=sml"/>
                <?php } else { ?>
                    <img class="nav-me-img" src="https://www.habbo.com/habbo-imaging/avatarimage?figure=0&direction=2&head_direction=3&action&size=m&gesture=sml"/>
                <?php } ?>
            </div>
        </a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav mr-auto">
                <?php if(Users::SessionHasRank(1)) { ?>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                            $Username
                        </a>
                        <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                            <a class="dropdown-item" href="/settings">Settings</a>
                            <a class="dropdown-item" href="/logout">Logout</a>
                        </div>
                    </li>

                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                            <i class="fa fa-users"></i> Community
                        </a>
                        <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                            <a class="dropdown-item" href="/apply">Applications</a>
                            <a class="dropdown-item" href="/online">Online $Sitename's ( $Online )</a>
                            <a class="dropdown-item" href="/feedback">Feedback</a>
                        </div>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="/management"><i class="fa fa-anchor"></i> Management</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="/store"><i class="fa fa-shopping-cart"></i> Store</a>
                    </li>
                <?php } else { ?>
                    <li class="nav-item">
                        <a class="nav-link" href="/">Log In</a>
                    </li>
                <?php } ?>
            </ul>
            <ul class="navbar-nav">
                <?php if(Users::SessionHasRank(6)) { ?>
                    <li class="nav-item">
                        <a class="nav-link" href="/ase"><i class="fa fa-cogs"></i> ASE</a>
                    </li>
                <?php } ?>

                <?php if(Users::SessionHasRank(1)) { ?>

                <?php } else { ?>
                    <li class="nav-item">
                        <a class="nav-link" href="/register"><i class="fa fa-user-plus"></i> Register</a>
                    </li>
                <?php } ?>
            </ul>
        </div>
    </div>
</nav>

<br />