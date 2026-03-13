<?php $url = substr(CMS::$Router->Request->SubUrls[0], 1); ?>
<div class="container">
    <div class="row">
        <div class="col-md-4">
            <?php if(Users::SessionHasRank(10)) { ?>
                <div class="card">
                    <div class="card-body">
                        <img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=$profile_look&headonly=0&direction=4&head_direction=4&&size=m">
                        <img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=$profile_look&headonly=0&direction=4&head_direction=4&&size=s">
                        <img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=$profile_look&headonly=1&direction=4&head_direction=4&&size=s">
                        <hr />
                        <img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=$profile_look&headonly=0&direction=2&head_direction=2&&size=m">
                        <img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=$profile_look&headonly=0&direction=2&head_direction=2&&size=s">
                        <img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=$profile_look&headonly=1&direction=2&head_direction=2&&size=s">
                        <hr />
                        <img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=$profile_look&headonly=0&direction=2&head_direction=2&&size=m&action=std,wav&gesture=sml">
                        <img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=$profile_look&headonly=0&direction=2&head_direction=2&&size=s&action=std,wav&gesture=sml">
                        <img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=$profile_look&headonly=1&direction=2&head_direction=2&&size=s&action=std,wav&gesture=sml">

                    </div>
                </div>
                <br />
            <?php } ?>
            
            <div class="card">
                <div class="card-header h-white bg-success">
                    <i class="fa fa-comments"></i>
                    Gastenboek
                </div>
                <div class="card-body profile-comments">
                    <?php if(Users::SessionHasRank(1)) { ?>
                        <form action="" method="post">
                            <div class="input-group mb-3">
                                <input name="comment" type="text" class="form-control" placeholder="Schrijf een bericht...">
                                <div class="input-group-append">
                                    <button class="btn btn-success" type="submit"><i class="fa fa-paper-plane"></i> Plaats</button>
                                </div>
                            </div>
                        </form>
                        <hr />
                    <?php } else {  } ?>
                    <?php
                        $id = Users::Name2Id($url);
                        $SQL1 = CMS::$SQL->Query("SELECT * FROM users_profile_messages WHERE user_id_to = '$id' ORDER BY timestamp DESC");
                        while ($SQL1R = $SQL1->fetch_object()) {
                            echo '<div class="profile-comment">
                            <small><user class="float-left">From: '.Users::Id2Name($SQL1R->user_id_from).'</user>
                            <time class="float-right">'.Site::Date($SQL1R->timestamp).'</time></small><br />
                            '.$SQL1R->message.'
                            </div>';
                        }
                    ?>
                    <br />
                </div>
            </div>

            <br />

           
        </div>

        <div class="col-md-4">
            <div class="card border-radius-5px">
                <div class="card-body border-radius-5px profile-box-background">
                    <div class="profile-box">
                        <center class="color-white">
                            <div class="profile-avatar-box">
                                <img style="-webkit-filter: drop-shadow(0 1px 0 #FFF) drop-shadow(0 -1px 0 #FFF) drop-shadow(1px 0 0 #FFF) drop-shadow(-1px 0 0 #FFF) drop-shadow(0 0 10px transparent);" src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=$profile_look&headonly=0&direction=2&head_direction=3&action=wav&gesture=sml&size=m" />
                            </div>
                            <h1 class="profile-username">$profile_username</h1>
                            <i class="fa fa-quote-left"></i> $profile_motto <i class="fa fa-quote-right"></i>
                        </center>
                    </div>
                </div>
            </div>

            <br />

            <div class="card">
                <div class="card-header h-white bg-danger">
                    <i class="fa fa-comment"></i>
                    Profiel
                </div>
                <div class="card-body">
                    <p>
                        $profile_biography
                    </p>
                </div>
            </div>

            <br />

             <div class="card">
                <div class="card-header h-white bg-warning">
                    <i class="fa fa-users"></i>
                    Vriendenlijst
                </div>
                <div class="card-body profile-comments">
                    <?php
                    $id = Users::Name2Id($url);
                    $SQL1 = CMS::$SQL->Query("SELECT * FROM messenger_friendships WHERE user_one_id = '$id' ORDER BY friends_since DESC");
                    while ($SQL1R = $SQL1->fetch_object()) {
                        echo '
                            <div class="profile-friend row">
                                <div class="col-md-3">
                                    <img style="margin:-20px 0px 0px 0px;" src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure='.Users::InfoID($SQL1R->user_two_id, 'look').'&headonly=0&direction=2&head_direction=3&action=wav&gesture=sml&size=m" />
                                </div>
                                <div class="col-md-9">
                                    <a href="/profile/'.Users::InfoID($SQL1R->user_two_id, 'username').'" class="profile-friend-name">'.Users::InfoID($SQL1R->user_two_id, 'username').'</a><br />
                                    <name class="profile-friend-motto text-truncate">'.htmlspecialchars(Users::InfoID($SQL1R->user_two_id, 'motto')).'</name>
                                </div>
                            </div>
                            <hr />
                        ';
                    }
                    ?>

                </div>
            </div>

        </div>

        <div class="col-md-4">
            <div class="card">
                <div class="card-header h-white bg-purple">
                    <i class="fa fa-info-circle"></i>
                    Statistieken 
                </div>
                <div class="card-body row">
                    <div class="col-md-6">
                       Functie:<br />
                        <small>$profile_rank</small>
                    </div>

                    <div class="col-md-6">
                        $Sitename sinds:<br />
                        <small>$profile_registered</small>
                    </div>

                    <div class="col-md-12"><br /></div>

                    <div class="col-md-6">
                        Credits:<br />
                        <small>$profile_credits</small>
                    </div>

                    <div class="col-md-6">
                        Diamanten:<br />
                        <small>$profile_diamonds</small>
                    </div>
					

                    <div class="col-md-12"><br /></div>

                    <div class="col-md-6">
                        Laatst online:<br />
                        <small>$profile_last_online</small>
                    </div>

                </div>
            </div>

            <br />

            <div class="card">
                <div class="card-header h-white bg-info">
                    <i class="fa fa-star"></i>
                   Mijn badges
                </div>
                <div class="card-body profile-badges">
                    <center>
                        <?php
                        $id = Users::Name2Id($url);
                        $SQL1 = CMS::$SQL->Query("SELECT * FROM users_badges WHERE user_id = '$id'");
                        while ($SQL1R = $SQL1->fetch_object()) {
                            echo '<div class="profile-badge-holder">
                                <img class="profile-badge" src="/swf/c_images/album1584/'.$SQL1R->badge_code.'.gif" />
                            </div>';
                        }
                        ?>
                        <br /><br />
                    </center>
                </div>
            </div>
        </div>


    </div>
</div>

<?php if(Users::SessionHasRank(1)) { ?>
    <div class="modal fade" id="buy-badge" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">Buy badge</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    Hey $Username! You are about to buy a head-badge. This will cost you 100 Diamonds. Are you sure you want to continue?
                    <br />
                    <br />
                    <?php if(Users::$Session->GetFromDb('online') == '1') { ?>
                        <text style="color:red;">You are currently in the client! Log out in order to continue.</text>
                    <?php } elseif(Users::Currency('5') < 100) { ?>
                        <text style="color:red;">You don't have enough diamonds to buy a badge.</text>
                    <?php } else { ?>
                        <hr />
                        <form action="" method="post" class="row">
                            <div class="col-md-4">
                                <center>
                                    <img src="https://www.habbo.nl/habbo-imaging/avatarimage?figure=$profile_look&size=m&direction=2&head_direction=4&headonly=1" />
                                    <button type="submit" name="buy_badge_1" class="btn btn-sm btn-success">Buy</button>
                                </center>
                            </div>
                            <div class="col-md-4">
                                <center>
                                    <img src="https://www.habbo.nl/habbo-imaging/avatarimage?figure=$profile_look&size=m&direction=3&head_direction=3&headonly=1" />
                                    <button type="submit" name="buy_badge_2" class="btn btn-sm btn-success">Buy</button>
                                </center>
                            </div>
                            <div class="col-md-4">
                                <center>
                                    <img src="https://www.habbo.nl/habbo-imaging/avatarimage?figure=$profile_look&size=m&direction=4&head_direction=2&headonly=1" />
                                    <button type="submit" name="buy_badge_3" class="btn btn-sm btn-success">Buy</button>
                                </center>
                            </div>
                        </form>
                    <?php } ?>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>
<?php } ?>
