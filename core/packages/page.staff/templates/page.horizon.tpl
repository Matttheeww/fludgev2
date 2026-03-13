<style>
    body {
        overflow: hidden;
    }
</style>
<div class="container">
    <div class="row">
        <div class="col-md-4"></div>
        <div class="col-md-4"></div>
        <div class="col-md-4">
            $staff_card
        </div>
        <div class="col-md-12">
            <?php
                $SQL1 = CMS::$SQL->Query("SELECT * FROM users WHERE rank >= 6");
                echo '<div style="margin: -150px 0px 0px 0px; background: url(/core/assets/images/staffbg.png) no-repeat; min-width: 1226px; min-height: 923px;">';
                while ($SQL1R = $SQL1->fetch_object()) {
                    if($SQL1R->online == "1") {
                        echo '
                            <a href="/management/' . $SQL1R->username . '" >
                                <div data-toggle="tooltip" data-placement="top" title="' . $SQL1R->username . '" style="position:absolute; margin:' . $SQL1R->site_pos . '; background:url(https://www.habbo.com/habbo-imaging/avatarimage?figure=' . $SQL1R->look . '&direction='.$SQL1R->site_dir.'&head_direction='.$SQL1R->site_dir.'&action=sit&size=m&gesture=sml) no-repeat; min-width:64px; min-height:110px;"></div>
                            </a>
                        ';
                    } else {
                        echo '
                            <a href="/management/' . $SQL1R->username . '" >
                                <div data-toggle="tooltip" data-placement="top" title="' . $SQL1R->username . '" style="opacity: 0.6; position:absolute; margin:' . $SQL1R->site_pos . '; background:url(https://www.habbo.com/habbo-imaging/avatarimage?figure=' . $SQL1R->look . '&direction='.$SQL1R->site_dir.'&head_direction='.$SQL1R->site_dir.'&action=sit&size=m&gesture=sml) no-repeat; min-width:64px; min-height:110px;"></div>
                            </a>
                        ';
                    }
                }
                echo '</div>';
            ?>
        </div>
    </div>
</div>