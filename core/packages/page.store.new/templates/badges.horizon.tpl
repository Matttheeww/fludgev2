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
                        <h4>Koop diamanten! </h4>
                        <hr />
						 <?php echo AlertNoTitle::Info('Wissel hier je muntjes in voor diamanten.'); ?>
                        <?php
                        $SQL1 = CMS::$SQL->Query("SELECT * FROM store_products WHERE category = '2' ORDER BY order_num");
                        if($SQL1->num_rows > 0) {
                            while ($SQL1R = $SQL1->fetch_object()) {
                                echo '
                                <div class="card">
                                    <div class="card-body">
                                        <div class="row">
                                            <div class="col-md-2">
                                                <input type="hidden" name="token" value="<?= $_SESSION['token'] ?>">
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
                       <i class="fa fa-wallet"></i>
                        Portemonnee
                    </div>
                    <div class="card-body">
                        <p>
					<i class="far fa-gem"></i> Je hebt nu <strong><?php echo Users::Currency('5'); ?></strong> diamanten en <strong><?php echo Users::$Session->GetFromDb('pixels'); ?></strong> muntjes.
					    <img src="https://imgur.com/O8ZJIYt.png" style="margin-left: 90px;">
						
                        </p>
                    </div>
					
                </div>
                    <br />
                    <div class="card">
                        <div class="card-header h-white bg-primary">
                            <i class="fa fa-info-circle"></i>
                            Wat kan ik met diamanten?
                        </div>
                        <div class="card-body">
                            <p>
                              
								Diamanten zijn dé wisselkoers die ervoor zorgt dat onze financiële economie op rolletjes blijft draaien.
								Het wordt voornamelijk gebruikt voor het kopen van rares en limited edition meubels in onze in-game catalogus. Hier worden vaak casino's mee gebouwd.
								Je hebt muntjes nodig voor het kopen van diamanten, deze kosten dus echt geld.
                            </p>
                        </div>
                    </div>
                </div>

            </div>
        </div>

    </div>
</form>