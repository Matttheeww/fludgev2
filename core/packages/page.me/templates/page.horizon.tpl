<div class="container">
    <div class="row">
        <div class="col-md-12">

            <?php //echo AlertNoTitle::Info('Feel free to join our Discord! Click <a href="https://discordapp.com/invite/YBbZRm" target="_blank">here</a>!'); ?>
            <?php
                if(Users::$Session->GetFromDb('mail_verified') === "0")
                {
                    echo AlertNoTitle::Danger('Please <a href="/settings/contact">verify</a> your mail to unlock all website / client features!');
                }

            ?>

        </div>
        <div class="col-md-8">
            <div class="box-me">
                <div class="bottom">
                    <img class="user-image" src="https://www.habbo.com/habbo-imaging/avatarimage?figure=$User_look&direction=2&head_direction=3&action&size=l&gesture=sml"/>

                    <div class="username">
                        $Username
                        <?php if(Users::SessionHasRank(6)) { ?>
                        <img src="/swf/c_images/album1584/ADM.gif" />
                        <?php } ?>
                    </div>
                    <div class="motto">$User_motto</div>
<!--                        <img class="staff-badge float-right" src="/swf/c_images/album1584/ADM.gif" />-->
                </div>
            </div>
            <div class="box-userstats" style="overflow: hidden;">
                <div class="row">
                    <div class="col-md-4" style="padding-right: 0 !important;">
                        <div class="me-stats-box credits">
                            <img src="/core/assets/images/credit.png" />
                            $User_credits Credits
                        </div>
                    </div>
                    <div class="col-md-4" style="padding-left: 0 !important; padding-right: 0 !important;">
                        <div class="me-stats-box diamonds">
                            <img src="/core/assets/images/diamond.png" />
                            $User_diamonds Diamanten
                        </div>
                    </div>
                    <div class="col-md-4" style="padding-left: 0 !important;">
                        <div class="me-stats-box duckets">
                            <img src="/core/assets/images/ducket.png" />
                            $User_duckets Duckets
                        </div>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-12">
                    <div id="carouselExampleSlidesOnly" class="carousel slide" data-ride="carousel" style="max-height: 290px; overflow: hidden;">
                        <div class="carousel-inner">
                            <?php
                            $SQL1 = CMS::$SQL->Query("SELECT * FROM cms_news ORDER BY id DESC LIMIT 1");
                            while ($SQL1R = $SQL1->fetch_object()) {
                                echo '
                                <div class="carousel-item active">
                                    <h4 style="color:white; position: absolute; top: 30px; left: 16px; font-weight: 100">'.$SQL1R->title.'</h4>
                                    <a href="/news/'.$SQL1R->id.'" style="position: absolute; bottom: 8px; right: 16px;" class="btn btn-success">Lees meer <i class="fa fa-arrow-right"></i></a>
                                    <img class="d-block w-100" src="'.$SQL1R->image.'" alt="'.$SQL1R->image.'">
                                </div>';
                            }
                            ?>
                            <?php
                            $SQL1 = CMS::$SQL->Query("SELECT * FROM cms_news ORDER BY id DESC LIMIT 4 OFFSET 1");
                            while ($SQL1R = $SQL1->fetch_object()) {
                                echo '
                                <div class="carousel-item">
                                    <h4 style="color:white; position: absolute; top: 30px; left: 16px; font-weight: 100">'.$SQL1R->title.'</h4>
                                    <a href="/news/'.$SQL1R->id.'" style="position: absolute; bottom: 8px; right: 16px;" class="btn btn-success">Lees meer <i class="fa fa-arrow-right"></i></a>
                                    <img class="d-block w-100" src="'.$SQL1R->image.'" alt="'.$SQL1R->image.'">
                                </div>';
                            }
                            ?>
                        </div>
                    </div>
                    <br />
                </div>
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header h-white bg-info">
                            <i class="fa fa-user-plus"></i> Nieuwste $Sitename
                        </div>
                        <div class="card-body new-user-me">
                            <div class="row">
                                <div class="col-md-3">
                                    <center>
                                        <?php
                                        $SQL1 = CMS::$SQL->Query("SELECT id, username, look FROM users ORDER BY id DESC LIMIT 1");
                                        while ($SQL1R = $SQL1->fetch_object()) {
                                            echo '<img class="hidden-xs hidden-sm" style="margin:-20px 0px 0px 0px;" src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure='.$SQL1R->look.'&headonly=0&direction=2&head_direction=3&action=wav&gesture=sml&size=m" />';
                                            $this->Define('newuser', $SQL1R->username);
                                        }
                                        ?>
                                    </center>
                                </div>
                                <div class="col-md-9 dark-overlay">
                                    <p style="color:white; font-weight:500;">
                                        $newuser 
										
                                    </p>
									<p style="color:white; font-weight:200;">
								      Welkom in Fludge, en veel speelplezier!
									</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header h-white bg-extra-1">
                            <i class="fa fa-chart-area"></i> $Sitename statistieken
                        </div>
                        <div class="card-body">
                            <i class="fa fa-shopping-cart"></i> <b>$stats_furni</b> meubels in de shop<br />
                            <i class="fa fa-home"></i> <b>$rooms</b> gemaakte kamers<br />
                            <i class="fa fa-user"></i> <b>$users</b> geregistreerde gebruikers<br />
							<i class="fa fa-ban"></i> <b>$banned_users</b> verbannen gebruikers<br />
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card">
                <div class="card-header h-white bg-purple">
                    <i class="fa fa-music"></i> $Sitename Radio
                </div>
                <div class="card-body">
                    <center style="margin: -8px 0px 0px 0px;">
                        <audio id="player" src="http://opportunity.shoutca.st:8102/stream?type=http&nocache=15" autoplay="true" volume="0.05"></audio>
                        <img src="/core/assets/images/play.png" style="cursor:pointer;margin-top:7px;" onclick="document.getElementById('player').play()">
                        <img src="/core/assets/images/pauze.png" style="cursor:pointer;margin-top:7px;" onclick="document.getElementById('player').pause()">
                        <img src="/core/assets/images/min.png" style="cursor:pointer;margin-top:7px;" onclick="document.getElementById('player').volume -= 0.1">
                        <img src="/core/assets/images/plus.png" style="cursor:pointer;margin-top:7px;" onclick="document.getElementById('player').volume += 0.1">
                        <img src="/core/assets/images/uit.png" style="cursor:pointer;margin-top:7px;" onclick="document.getElementById('player').volume = 0">
                        <img src="/core/assets/images/vol.png" style="cursor:pointer;margin-top:7px;" onclick="document.getElementById('player').volume = 1">
						
                    </center>
                </div>
				
            </div>
			<br>
            <div class="card">
                <div class="card-header h-white bg-success">
                    <i class="fa fa-signal"></i> Referral systeem
                </div>
                <div class="card-body">
                    <center>
                        <div class="safe-link">
                            <safe class="safe">
                                <i class="fa fa-lock"></i> Secure
                            </safe> |
                            <?php echo Config::R('website_url'); ?>/register?ref=$Username
                        </div>
                    </center>
                    <br />
                    <div class="row">
                        <div class="col-md-5">
                            <img src="/core/assets/images/frank.gif" />
                        </div>
                        <div class="col-md-7">
                            <div class="ref float-left">
                                <span>$User_referrals</span><br />
                                <img src="/core/assets/images/people.png" />
                                <br /><br />
                            </div>
                            <div class="ref float-right">
                                <img src="/core/assets/images/diamond2.png" />
                                <span>$User_referrals_earnings</span>
                                <a href="#" class="btn btn-sm btn-primary" data-toggle="modal" data-target="#referral">Claim</a>
                                <br /><br />
                            </div>
                        </div>
                    </div>

                </div>
            </div>

            <br />
        <iframe src="https://discordapp.com/widget?id=543117945459441675&theme=dark" width="350" height="500" allowtransparency="true" frameborder="0"></iframe>

		</div>
    </div>
</div>

<form action="" method="post">
    <div class="modal fade" id="referral" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">Claimen</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    Hi $Username! Je staat op het punt diamanten te krijgen die je hebt verdient door vrienden uit te nodigen.
                    Weet je zeker dat je dat wilt? <strong>Je krijgt dan $User_referrals_earnings diamanten!</strong>

                    <?php if(Users::$Session->GetFromDb('online') == "1") { ?>
                        <br /><br />
                        <p style="color:red;">Je bent momenteel online. Sluit het hotel af om door te gaan!</p>
                    <?php } ?>
                </div>
                <div class="modal-footer">
                    <?php if(Users::$Session->GetFromDb('online') == "1") { ?>
                        <a href="#" class="btn btn-danger" data-toggle="tooltip" data-placement="top" title="Sluit eerst het hotel af!">
                            <i class="fa fa-coins"></i>
                            Doorgaan
                        </a>
                    <?php } else { ?>
                        <input name="claim" value="set" type="hidden" />
                        <button type="submit" class="btn btn-success">
                            <i class="fa fa-coins"></i>
                            Doorgaan
                        </button>
                    <?php } ?>
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Sluiten</button>
                </div>
            </div>
        </div>
    </div>
</form>