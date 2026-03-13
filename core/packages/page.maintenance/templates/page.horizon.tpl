<style>
    body {
        background:url(https://i.imgur.com/qAh78uR.png) top repeat-x #4ba0c5;
        font-family:"Ubuntu";
        width:100%;
    }

    h1 {
        text-shadow:0 3px 3px #000;
        vertical-align:middle;
        text-align:center;
        width:100%;
        height:100%;
        color:#fff;
        font-size:50px;
    }

    h2 {
        text-shadow:0 3px 3px #000;
        vertical-align:middle;
        text-align:center;
        width:100%;
        height:100%;
        color:#fff;
        font-size:25px;
    }

    /* SELECTION */

    ::selection {
        background:#2980b9;
        text-shadow:none;
        color:#FFF;
    }

    .maintenance-btns {
        margin: 10px 0px 0px 10px;
        padding: 5px;
        background: white;
        -webkit-border-radius: 5px;
        -moz-border-radius: 5px;
        border-radius: 5px;
    }
</style>
<div class="btn-group maintenance-btns" role="group">
    <a href="#" class="btn btn-sm btn-success" data-toggle="modal" data-target="#login">Staff Login</a>
</div>

<link rel="stylesheet" type="text/css" href="https://fonts.googleapis.com/css?family=Ubuntu:300,400,500">
<center>
    <div class="vc_empty_space" style="height: 30vh"></div>
    <img src="/core/assets/images/logo.png" />
    <h1>We are in maintenance!</h1>
    <h2>Come back at a later time! ;)</h2>
<!--    <a href="https://discord.gg/Ah5qc2g" target="_blank" class="btn btn-dark">-->
<!--        <i class="fab fa-discord"></i> Chat with us on Discord!-->
<!--    </a>-->
</center>

<div class="modal fade" id="login" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="exampleModalLabel">Staff Login</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <form action="/login/submit" method="post">
                <div class="modal-body">
                    <input name="loginusername" placeholder="$Sitename-username..." class="form-control" />
                    <small><i class="fa fa-user"></i> Username</small>
                    <br /><br />
                    <input name="loginpassword" type="password" placeholder="And your password..." class="form-control" />
                    <small><i class="fa fa-lock"></i> Password</small>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                    <button type="submit" class="btn btn-primary">Log In</button>
                </div>
            </form>
        </div>
    </div>
</div>