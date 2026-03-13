<form method="post" action="">
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="store-navigation" style="background-color: white; padding: 10px; border-radius: 5px;">
                    <a href="/store" class="btn btn-sm btn-primary">Muntjes</a>
                    <a href="/store/diamonds" class="btn btn-sm btn-info">Diamanten</a>
                    <a href="/store/packages" class="btn btn-sm btn-success">Rare pakketten</a>
                    <a href="/store/vip" class="btn btn-sm btn-warning">$Sitename VIP</a>
                    <a href="/store/customs" class="btn btn-sm btn-danger">Hoofdbadge</a>
					<a href="/store/statue" class="btn btn-sm btn-primary">Standbeeld</a>
                  
                </div>
                <br />
                $Alert
            </div>

            <div class="col-md-8">
                <div class="card">
                    <div class="card-body">
                        <h4>Koop hier een persoonlijk standbeeld. </h4>
                        <hr />
						 <?php echo AlertNoTitle::Info('Het maken van een standbeeld kost handmatig werk aangevuld met liefde, gun onze Developers minimaal 1 dag de tijd. '); ?>
						<center> 
<img src="https://imgur.com/VSVYgJw.png">
</center>
                        <?php
                        $SQL1 = CMS::$SQL->Query("SELECT * FROM store_products WHERE category = '3' ORDER BY order_num");
                        if($SQL1->num_rows > 0) {
                            while ($SQL1R = $SQL1->fetch_object()) {
                                echo '
                                <div class="card">
                                    <div class="card-body">
                                        <div class="row">
                                            <div class="col-md-2">
                                                <input type="radio" name="product" value="'.$SQL1R->id.'" />
                                            </div>
                                            <div class="col-md-6">
                                                '.$SQL1R->name.'
                                            </div>
                                            <div class="col-md-4">
                                                <span class="badge badge-info">'.$SQL1R->extra_data.' Muntjes</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            ';
                            }
                        } else {
                            echo AlertNoTitle::Info('There are no products added to this page yet.');
                        }
                        ?>
                        <hr />
                        <div class="row">
                            <div class="col-md-5"></div>
                            <div class="col-md-4">
                                <input type="hidden" name="token" value="<?= $_SESSION['token'] ?>">
                                <input name="username" class="form-control" placeholder="$Sitename-username" value="$Username" required />
                            </div>
                            <div class="col-md-3">
                                <button type="submit" class="btn btn-success float-right">
                                    Ga verder!
                                    <i class="fa fa-arrow-right"></i>
                                </button>
                            </div>
                        </div>
				
                        </div>
                    </div>
                </div>
				
                <div class="col-md-4">
                  <div class="card">
                    <div class="card-header h-white bg-danger">
                       <i class="fa fa-info-circle"></i>
                        Hoe werkt dit?
                    </div>
                    <div class="card-body">
                        <p>
					<b>Stap 1</b>: Kies een van de voorbeelden.*
					<br>
					<b>Stap 2</b>: Klik de juiste aan en ga verder!
					<br>
					<b>Stap 3</b>: Bedankt voor je aankoop, meld je bij een medewerker.
					<br>
					<b>Stap 4</b>: Een developer gaat direct aan de slag met jouw standbeeld.
					<br>
					<b>Stap 5</b>: Je ontvangt je standbeeld persoonlijk. Veel plezier!
					<br><br>
					<i>*Heb je een ander standbeeld idee? Meld dit dan. Alles valt te bespreken.</i>
                        </p>
                    </div>
				
                </div>
                    <br />
                    <div class="card">
                        <div class="card-header h-white bg-primary">
                            <i class="fa fa-wallet"></i>
                           Portemonnee
                        </div>
                        <div class="card-body">
                            <p>
                              <i class="far fa-gem"></i> Je hebt nu <strong><?php echo Users::$Session->GetFromDb('pixels'); ?></strong> muntjes.
				
								
                            </p>
                        </div>
                    </div>
                </div>

            </div>
        </div>

    </div>
</form>