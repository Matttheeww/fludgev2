<div class="container">
    <div class="row">
        <?php
            $SQL1 = CMS::$SQL->Query("SELECT * FROM users WHERE online = '1' ORDER BY rank DESC");
            if($SQL1->num_rows > 0) {
                while ($SQL1R = $SQL1->fetch_object()) {
                    echo '
                    <div class="col-md-2">
                        <div class="card">
                            <div class="card-header">
                                <center>
                                    <b>' . $SQL1R->username . '</b><br />
                                    <a href="/profile/' . $SQL1R->username . '"><img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=' . $SQL1R->look . '&headonly=0&direction=2&head_direction=3&action=wav&gesture=sml&size=m" data-toggle="tooltip" data-placement="bottom" title="' . $SQL1R->username . ' - '.Users::rankName($SQL1R->rank).'" /></a>
                                </center>
                            </div>
                        </div><br />
                    </div>';
                }
            } else {
                echo '<div class="col-md-12">'.Alert::Primary(':(', 'Er  zijn momenteel geen spelers online.').'</div>';
            }
        ?>
    </div>
</div>