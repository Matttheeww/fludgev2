<div class="container">
    <div class="row">

   

        <div class="col-md-12">
            <div class="card">
                <div class="card-header h-white bg-info">
                    <i class="fa fa-gem"></i>
                    Meeste diamanten
                </div>
                <div class="card-body">
                    <div class="container">
					
    <div class="row">
        <?php
            $SQL1 = CMS::$SQL->Query("SELECT users.id,username,look,credits,users_currency.amount, users_currency.type AS hof_points FROM users INNER JOIN users_currency ON users.id=users_currency.user_id WHERE users_currency.type = 5 AND users.rank < 5 AND NOT users.id= 38 AND NOT users.id = 37 ORDER BY users_currency.amount DESC LIMIT 6");
            if($SQL1->num_rows > 0) {
                while ($SQL1R = $SQL1->fetch_object()) {
                    echo '
                    <div class="col-md-2">
                        <div class="card">
                            <div class="card-header">
                                <center>
                                    <b>' . $SQL1R->username . ' <br><i class="fa fa-gem"></i>&nbsp;' . $SQL1R->amount . '</b><br />
                                    <a href="/profile/' . $SQL1R->username . '"><img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=' . $SQL1R->look . '&headonly=0&direction=2&head_direction=3&action=wav&gesture=sml&size=m"></a>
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


                </div>
				
            </div>

				<br>
        </div>
	
  <div class="col-md-12">
            <div class="card">
                <div class="card-header h-white bg-warning">
                    <i class="fa fa-star"></i>
                    Meeste event sterren
                </div>
                <div class="card-body">
                    <div class="container">
    <div class="row">
        <?php
            $SQL1 = CMS::$SQL->Query("SELECT users.id,username,look,credits,users_currency.amount, users_currency.type AS hof_points FROM users INNER JOIN users_currency ON users.id=users_currency.user_id WHERE users_currency.type = 103 AND users.rank < 5 ORDER BY users_currency.amount DESC LIMIT 6");
            if($SQL1->num_rows > 0) {
                while ($SQL1R = $SQL1->fetch_object()) {
                    echo '
                    <div class="col-md-2">
                        <div class="card">
                            <div class="card-header">
                                <center>
                                    <b>' . $SQL1R->username . ' <br><i class="fa fa-star"></i>&nbsp;' . $SQL1R->amount . '</b><br />
                                    <a href="/profile/' . $SQL1R->username . ' "><img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=' . $SQL1R->look . '&headonly=0&direction=2&head_direction=3&action=wav&gesture=sml&size=m"></a>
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


                </div>
            </div>
			<br>
        </div>
		  <div class="col-md-12">
            <div class="card">
                <div class="card-header h-white bg-success">
                    <i class="fa fa-coins"></i>
                    Meeste credits
                </div>
                <div class="card-body">
                    <div class="container">
    <div class="row">
        <?php
            $SQL1 = CMS::$SQL->Query("SELECT * FROM users WHERE users.rank < 5 ORDER BY users.credits DESC LIMIT 6");
            if($SQL1->num_rows > 0) {
                while ($SQL1R = $SQL1->fetch_object()) {
                    echo '
                    <div class="col-md-2">
                        <div class="card">
                            <div class="card-header">
                                <center>
                                    <b>' . $SQL1R->username . ' <br><i class="fa fa-coins"></i>&nbsp;' . $SQL1R->credits . '</b><br />
                                    <a href="/profile/' . $SQL1R->username . ' "><img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=' . $SQL1R->look . '&headonly=0&direction=2&head_direction=3&action=wav&gesture=sml&size=m"></a>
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


                </div>
            </div>
			<br>
      </div>
			
      
		<div class="col-md-12">
            <div class="card">
                <div class="card-header h-white bg-danger">
                    <i class="fa fa-money-bill-alt"></i>
                    Meeste muntjes
                </div>
                <div class="card-body">
                    <div class="container">
    <div class="row">
        <?php
            $SQL1 = CMS::$SQL->Query("SELECT * FROM users WHERE users.rank < 5 ORDER BY users.pixels DESC LIMIT 6");
            if($SQL1->num_rows > 0) {
                while ($SQL1R = $SQL1->fetch_object()) {
                    echo '
                    <div class="col-md-2">
                        <div class="card">
                            <div class="card-header">
                                <center>
                                    <b>' . $SQL1R->username . ' <br><i class="fa fa-money-bill-alt"></i>&nbsp;' . $SQL1R->pixels . '</b><br />
                                    <a href="/profile/' . $SQL1R->username . ' "><img src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=' . $SQL1R->look . '&headonly=0&direction=2&head_direction=3&action=wav&gesture=sml&size=m"></a>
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


                </div>
            </div>

        </div>
    </div>
	
