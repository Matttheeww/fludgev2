<div class="container">
    <div class="index_container">
        <div class="row">
            <div class="col-md-12">$Error</div>
            <div class="col-md-4">
                <div class="card">
                    <div class="card-header h-white bg-dark">
                        <i class="fa fa-sign-in-alt"></i>
                        Log in to $Sitename
                    </div>
                    <div class="card-body">
                        <form action="/login_submit" method="post">
                            <input id="loginusername" name="loginusername" placeholder="Fill in your $Sitename-username..." class="form-control" />
                            <div id="imager"></div>
                            <small><i class="fa fa-user"></i> Username</small>
                            <br /><br />
                            <input name="loginpassword" type="password" placeholder="And your password..." class="form-control" />
                            <small><i class="fa fa-lock"></i> Password</small>
                            <br /><br />
                            <button type="submit" class="btn btn-sm btn-block btn-success">
                                <i class="fa fa-arrow-right"></i>
                                Log In
                            </button>
                            <a href="/register" class="btn btn-sm btn-block btn-info">
                                <i class="fa fa-user-plus"></i>
                                New? Register!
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
                            <h1 class="h-white" style="font-weight: 100;">Welcome to $Sitename!</h1>
                        </center>
                        <p class="index-info-text">
                            Your new favourite hang-out place on the internet! Meet new people, build rooms just
                            to your needs and take care of your own pets!
                            <br /><br />
                            On a daily basis we add new updates and organize a ton of events!
                            $Sitename has a well organised catalogus filled with awesome furni
                            and a professional staff team which is out there 24/7 to help you with your problems!

                            <br /><br /><br /><br /><br /><br />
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
            $.post('/API/User',{username: $("#loginusername").val()}, function(data){
                // alert(data);
                if(data == '0'){
                    $('#imager').css("background-image", "url(/core/assets/images/ghost.png)");
                } else {
                    $('#imager').css("background-image", "url(https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure="+ data +"&headonly=0&direction=4&head_direction=3&gesture=sml&size=m)");
                }
            });
            // alert("Test");
        });
    });
</script>