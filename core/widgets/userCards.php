<?php
class userCard
{
    public static function Rank($rank, $col)
    {
        $SQL1 = CMS::$SQL->Query("SELECT * FROM users WHERE rank = '$rank'");
        if($SQL1->num_rows > 0) {
            while ($SQL1R = $SQL1->fetch_object()) {
                if($SQL1R->online == '1') {
                    $status = '<img style="margin: -4px 0px 0px 0px;" src="/core/assets/images/online.gif" />';
                } else {
                    $status = '<img style="margin: -4px 0px 0px 0px;" src="/core/assets/images/offline.gif" />';
                }
                echo '
                    <div class="col-md-'.$col.'">
                        <div class="card border-radius-5px">
                            <div class="card-body border-radius-5px profile-box-background">
                                <div class="profile-box">
                                    <center class="color-white">
                                        <div class="profile-avatar-box">
                                            <img style="-webkit-filter: drop-shadow(0 1px 0 #FFF) drop-shadow(0 -1px 0 #FFF) drop-shadow(1px 0 0 #FFF) drop-shadow(-1px 0 0 #FFF) drop-shadow(0 0 10px transparent);" src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure='.$SQL1R->look.'&headonly=0&direction=2&head_direction=3&action=wav&gesture=sml&size=m" />
                                        </div>
                                        <h1 class="profile-username">' . $SQL1R->username . '</h1>                                
                                        <i class="fa fa-quote-left"></i> '.htmlspecialchars($SQL1R->motto).' <i class="fa fa-quote-right"></i>
                                        <br />'.$status.' <span class="flag-icon flag-icon-'.$SQL1R->country_code.'"></span>
                                    </center>
                                </div>
                            </div>
                        </div>
                        <br />
                    </div>
                ';
            }
        } else {
            echo '
                <div class="col-md-'.$col.'">
                    <div class="card border-radius-5px">
                        <div class="card-body border-radius-5px profile-box-background">
                            <div class="profile-box">
                                <center class="color-white">
                                    <br />
                                    <div class="profile-avatar-box">
                                        <img style="-webkit-filter: drop-shadow(0 1px 0 #FFF) drop-shadow(0 -1px 0 #FFF) drop-shadow(1px 0 0 #FFF) drop-shadow(-1px 0 0 #FFF) drop-shadow(0 0 10px transparent);" src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=0&headonly=0&direction=2&head_direction=3&action=wav&gesture=sml&size=m" />
                                    </div>
                                    <i class="fa fa-arrow-right"></i> Rank not found
                                </center>
                            </div>
                        </div>
                    </div>
                    <br />
                </div>
            ';
        }

    }
}
?>