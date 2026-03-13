<div class="container">
    <div class="index_container">
        <div class="row">
            <div class="col-md-12">$Error</div>
            <div class="col-md-4">
                <div class="card">
                    <div class="card-header h-white bg-dark">
                        <i class="fa fa-sign-in-alt"></i>
                        Log in op $Sitename
                    </div>
                    <div class="card-body">
                        <form action="/login_submit" method="post">
                            <input type="hidden" name="token" value="<?= $_SESSION['token'] ?>">
                            <input id="loginusername" name="loginusername" placeholder="$Sitename-naam in..." class="form-control" />
                            <div id="imager"></div>
                            <small><i class="fa fa-user"></i> Fludge naam</small>
                            <br /><br />
                             <input name="loginpassword" type="password" placeholder="En je wachtwoord.." class="form-control" />
                            <small><i class="fa fa-lock"></i> Wachtwoord</small>
                            <br /><br />
                            <button type="submit" class="btn btn-sm btn-block btn-success">
                                <i class="fa fa-arrow-right"></i>
                                Log in
                            </button>
                            <a href="/register" class="btn btn-sm btn-block btn-info">
                                <i class="fa fa-user-plus"></i>
                                 Nieuw? Registreer gratis!
                            </a>
                        </form>
                    </div>
                </div>
                <br />
            </div>
            <div class="col-md-8">
                <div class="card index00">
                    <div class="card-body index-info">
                        <center>
                            <h1 class="h-white" style="font-weight: 100;">Welkom op $Sitename!</h1>
                        </center>
                        <p class="index-info-text">
                            
							Jouw nieuwe favoriete hang-out plek op het internet! Ontmoet nieuwe mensen, ontwerp kamers op je eigen fantasie-rijke manier en zorg
							voor je eigen dieren.
							 <br /><br />
							 In $Sitename vinden we updates erg belangrijk, deze zal je dagelijks kunnen zien. Daarnaast staan
							 events en gezelligheid voorop!
							 $Sitename heeft een grote georganiseerde catalogus met alles wat je nodig hebt, en een professioneel staff team dat dag en nacht
							 voor je klaar staat.

                            <br /><br /><br />
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
 
<style>
    #imager {
        width: 64px;
        height: 96px;
        margin-top: -97px;
        position: relative;
        float: right;
        background-image: url(/core/assets/images/ghost.png);
    }
</style>
 
<script>
    $(function(){
        $('#loginusername').keyup(function() {
            $.post('/api/user',{username: $("#loginusername").val()}, function(data){
                if(data == '0'){
                    $('#imager').css("background-image", "url('/core/assets/images/ghost.png')");
                } else {
                    $('#imager').css("background-image", "url('https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure="+ data +"&headonly=0&direction=4&head_direction=3&gesture=sml&size=m')");
                }
            });
        });
    });
</script>