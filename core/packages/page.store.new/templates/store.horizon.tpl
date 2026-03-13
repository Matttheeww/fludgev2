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
                        <h4>Welkom in de $Sitename webshop!</h4>
                        <hr />
                        <p>
                            De $Sitename webshop biedt je de mogelijkheid om een (kleine) donatie te doen om $Sitename online te helpen.
							Leden kunnen doneren door de betaaleenheid "muntjes" te kopen, dit is de wisselkoers die onze website gebruik om betalingen te doen.
							<br /><br />
							Met muntjes kun je diamanten, limited webshop rares en nog veel meer kopen. Kijk gerust eens rond!
							<br /><br />
							Vraag je je al af hoe je muntjes kunt kopen? Dit is vrij simpel. Kies hier beneden het bedrag dat je wilt doneren en het bijhorende muntjes aantal.
							Vervolgens wordt je automatisch doorgestuurd naar de betaal pagina.
							<br /><br />
							<strong>NOTE:</strong> We accepteren ook <b>iDeal</b> en <b>Paysafecard</b> betalingen, deze hebben alleen handmatige werk nodig. Hiervoor kun je contact opnemen met Elissa.
                        </p>
					
						<?php echo AlertNoTitle::Danger('Let op: dit kost echt geld.'); ?>
						<?php echo AlertNoTitle::success('Muntjes niet ontvangen? Re-check je betaling: <a href="/store/status">kik hier</a>'); ?>
						
                        <hr />
                        <div class="row">
                            <div class="col-md-3">
                            	<input type="hidden" name="token" value="<?= $_SESSION['token'] ?>">
                                <input name="shop_username" class="form-control" placeholder="$Sitename-username..." value="$Username" required />
                            </div>
                            <div class="col-md-4">
                                <select name="product" class="form-control" required>
                                    <?php
                                    $SQL1 = CMS::$SQL->Query("SELECT * FROM store_products  WHERE category = '1' ORDER BY order_num");
                                    if($SQL1->num_rows > 0) {
                                        while ($SQL1R = $SQL1->fetch_object()) {
                                            echo '<option value="'.$SQL1R->id.'">'.$SQL1R->name.' - €'.$SQL1R->price.'</option>';
                                        }
                                    } else {
                                        echo '<option value="NILL" disabled selected>Not configured yet.</option>';
                                    }
                                    ?>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <select name="payment_method" class="form-control">
                                    <option value="1">PayPal</option>
                                </select>
                            </div>
                            <div class="col-md-2">
                                <center>

                                    <button type="submit" class="btn btn-success">Continue</button>
                                </center>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card">
                    <div class="card-header h-white bg-success">
                        <i class="fa fa-check-circle"></i>
                        Re-check betaling status
                    </div>
                    <div class="card-body">
                        <p>
                            Net iets gekocht maar is hier iets mis gegaan? <a href="/store/status">Klik hier</a> om de status te bekijken!
                            Of klik <a href="/store/pay?step=1">hier</a> om verder te gaan met je vorige aankoop.
                        </p>
                    </div>
                </div>
				<br>
				<div class="card">
                    <div class="card-header h-white bg-danger">
                       <i class="fa fa-wallet"></i>
                        Portemonnee
                    </div>
                    <div class="card-body">
                        <p>
						 Je hebt nu <strong><?php echo Users::$Session->GetFromDb('pixels'); ?></strong> muntjes.
					    <img src="https://imgur.com/OVhr4hd.png" style="margin-left: 90px;">
						
                        </p>
                    </div>
                </div>
            </div>
			
			

        </div>


    </div>
</form>