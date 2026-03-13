<link href="/core/assets/avatar-generate/css/avatargenerate.css?v=<?php echo time(); ?>" rel="stylesheet" />

<form action="" method="post">
    <div class="container">
        <div class="index_container">
            <div class="row">
                <div class="col-md-12">$Error</div>
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-header h-white bg-dark">
                            <i class="fa fa-user-plus"></i>
                            Create an account
                        </div>
                        <div class="card-body">
                            <input name="name" placeholder="Choose an username" class="form-control" value="<?php echo formData::Write('name'); ?>" />
                            <small><i class="fa fa-user"></i> Username</small>
                            <br /><br />
                            <input name="mail" type="email" placeholder="What is your e-mail?" class="form-control" value="<?php echo formData::Write('mail'); ?>" />
                            <small><i class="fa fa-envelope"></i> E-Mail address ( can be verified! )</small>
                            <br /><br />
                            <input name="pass" type="password" placeholder="Please fill in an password" class="form-control" />
                            <small><i class="fa fa-lock"></i> Password</small>
                            <br /><br />
                            <input name="pass2" type="password" placeholder="Repeat your password" class="form-control" />
                            <small><i class="fa fa-lock-open"></i> Repeat password</small>
                            <br /><br />
                            <div class="row">
                                <div class="col-md-12">
                                     <script src="https://www.google.com/recaptcha/api.js" async defer></script>
                                    <div class="g-recaptcha" data-sitekey="6LfKEJAUAAAAAEIiN1DK3DsAdA0ak-mODwvZpAbU"></div>
                                        <em>
                                            Loading Captcha...<br>
                                            If it doesn't load, please disable Adblock!
                                        </em>
                                    
                                </div>
                                <div class="col-md-6">
                                    <a href="" class="btn btn-sm btn-block btn-primary"  data-toggle="modal" data-target="#exampleModal">
                                        Referral
                                        <i class="fa fa-coins"></i>
                                    </a>
                                </div>
                                <div class="col-md-6">
                                    <button type="submit" class="btn btn-sm btn-block btn-success">
                                        Continue!
                                        <i class="fa fa-arrow-right"></i>
                                    </button>
                                </div>
                            </div>
                            <div style="min-height: 5px!important;"></div>
                            <a href="/" class="btn btn-sm btn-block btn-info">
                                Already registered? Log in!
                                <i class="fa fa-sign-in-alt"></i>
                            </a>
                        </div>
                    </div>
                </div>
                <div class="col-md-8">
                    <div class="card">
                        <div class="card-header h-white bg-success">
                            <div class="float-right">
                                <i class="fa fa-magic"></i>
                                Lets get dressed
                            </div>
                        </div>
                        <div id="avatarSelector" style="margin: -90px 0px 0px 0px;">

                            <div class="main-navigation">
                                <ul>
                                    <li class="active"><a href="#" data-navigate="hd" data-subnav="gender"><img src="/core/assets/avatar-generate/img/body.png" /></a></li>
                                    <li><a href="#" data-navigate="hr" data-subnav="hair"><img src="/core/assets/avatar-generate/img/hair.png" /></a></li>
                                    <li><a href="#" data-navigate="ch" data-subnav="tops"><img src="/core/assets/avatar-generate/img/tops.png" /></a></li>
                                    <li><a href="#" data-navigate="lg" data-subnav="bottoms"><img src="/core/assets/avatar-generate/img/bottoms.png" /></a></li>
                                </ul>
                            </div>

                            <div class="sub-navigation">
                                <ul id="gender" class="display">
                                    <li><a href="#" class="male nav-selected" data-gender="M"></a></li>
                                    <li><a href="#" class="female" data-gender="F"></a></li>
                                </ul>
                                <ul id="hair" class="hidden">
                                    <li><a href="#" class="hair nav-selected" data-navigate="hr"></a></li><li><a href="#" class="hats" data-navigate="ha"></a></li>
                                    <li><a href="#" class="hair-accessories" data-navigate="he"></a></li>
                                    <li><a href="#" class="glasses" data-navigate="ea"></a></li>
                                    <li><a href="#" class="moustaches" data-navigate="fa"></a></li>
                                </ul>
                                <ul id="tops" class="hidden">
                                    <li><a href="#" class="tops nav-selected" data-navigate="ch"></a></li>
                                    <li><a href="#" class="chest" data-navigate="cp"></a></li>
                                    <li><a href="#" class="jackets" data-navigate="cc"></a></li>
                                    <li><a href="#" class="accessories" data-navigate="ca"></a></li>
                                </ul>
                                <ul id="bottoms" class="hidden">
                                    <li><a href="#" class="bottoms nav-selected" data-navigate="lg"></a></li>
                                    <li><a href="#" class="shoes" data-navigate="sh"></a></li>
                                    <li><a href="#" class="belts" data-navigate="wa"></a></li>
                                </ul>
                            </div>

                            <div id="clothes-colors">
                                <div id="clothes"></div>
                                <div id="colors"></div>
                            </div>

                            <div id="avatar">
                                <img id="myHabbo" src="" alt="My Habbo" title="My Habbo" />
                                <input type="hidden" name="habbo-avatar" id="avatar-code">
                                <input type="hidden" name="habbo-gender" id="avatar-gender">
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="exampleModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">Invited by a friend?</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    Fill in his/hers name and click close!<br />
                    <input name="ref" class="form-control" placeholder="Fill in a $Sitename-username.." value="$ref" />
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

</form>

<script src="/core/assets/avatar-generate/js/avatar.js" type="text/javascript"></script>