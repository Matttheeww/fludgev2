<form action="" method="post" class="row">
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="store-navigation" style="background-color: white; padding: 10px; border-radius: 5px;">
                    <a href="/store" class="btn btn-sm btn-primary">Muntjes</a>
                    <a href="/store/diamonds" class="btn btn-sm btn-info">Diamanten</a>
                    <a href="/store/packages" class="btn btn-sm btn-success">Rare pakketen</a>
                    <a href="/store/vip" class="btn btn-sm btn-warning">$Sitename VIP</a>
                    <a href="/store/customs" class="btn btn-sm btn-danger">Hoofdbadge</a>
					<a href="/store/statue" class="btn btn-sm btn-primary">Standbeeld</a>

                </div>
                <br />
                $Alert
            </div>

            <div class="col-md-6">
                <div class="card">
                    <div class="card-body">
                            <h4>Hoofd badge</h4>
                            <hr />

                            <p>
								Een persoonlijke badge kost 125 muntjes, en zal ook zichtbaar zijn in de catalogus. Zo kunnen je vrienden jouw badge ook kopen!
								Je hebt nu <i class="fa fa-coins"></i> <strong><?php echo Users::$Session->GetFromDb('pixels'); ?></strong> muntjes.
                            </p>

                            <hr />

                            <?php echo AlertNoTitle::Info('Let op: Custom kleding zal niet verschijnen!'); ?>
                            <div class="row">
                                <div class="col-md-4">
                                    <center>
                                        <img src="https://www.habbo.nl/habbo-imaging/avatarimage?figure=<?php echo Users::$Session->GetFromDb('look'); ?>&size=m&direction=2&gesture=sml&head_direction=4&headonly=1" />
                                        <span class="badge badge-info">1</span>
                                    </center>
                                </div>
                                <div class="col-md-4">
                                    <center>
                                        <img src="https://www.habbo.nl/habbo-imaging/avatarimage?figure=<?php echo Users::$Session->GetFromDb('look'); ?>&size=m&direction=3&gesture=sml&head_direction=3&headonly=1" />
                                        <span class="badge badge-info">2</span>
                                    </center>
                                </div>
                                <div class="col-md-4">
                                    <center>
                                        <img src="https://www.habbo.nl/habbo-imaging/avatarimage?figure=<?php echo Users::$Session->GetFromDb('look'); ?>&size=m&direction=4&gesture=sml&head_direction=2&headonly=1" />
                                        <span class="badge badge-info">3</span>
                                    </center>
                                </div>
                            </div>

                            <hr />
                            <div class="row">
                                <div class="col-md-8">
                                    <select name="direction" class="form-control">
                                        <option value="4">1</option>
                                        <option value="3">2</option>
                                        <option value="2">3</option>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <button type="submit" class="btn btn-block btn-success">Koop nu!</button>
                                </div>
                            </div>

                        </div>
                    </div>

                </div>
				<div class="col-md-4"><div class="card">
                        <div class="card-header h-white bg-primary">
                            <i class="fa fa-info-circle"></i>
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

            </div>
        </div>

    </div>
</form>