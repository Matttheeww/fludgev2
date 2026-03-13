<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item active">Edit user</li>
</ol>

<div class="container-fluid">

    <div class="row">

        <div class="col-md-12">
            $Alert
        </div>
        <div class="col-md-2">
            <div class="card">
                <div class="card-body">
                    <center>
                        <img src="https://www.habbo.com/habbo-imaging/avatarimage?figure=$edit_look&direction=2&head_direction=3&action&size=m&gesture=sml" />
                    </center>
                </div>
            </div>
        </div>

        <div class="col-md-6">
            <div class="card">
                <div class="card-body">
                    <strong class="">
                        <i class="fa fa-info-circle"></i>
                        Information
                    </strong>
                    <hr />
                    <form action="" method="post" class="row">
                        <input name="edit_id" value="$edit_id" type="hidden" />
                        <div class="col-md-6">
                            <input name="edit_username" class="form-control" value="$edit_username" readonly />
                            <small>Username</small>
                        </div>

                        <div class="col-md-6">
                            <input name="edit_mail" class="form-control" value="$edit_mail" readonly />
                            <small>E-Mail</small>
                        </div>

                        <div class="col-md-12"><br /></div>

                        <div class="col-md-6">
                            <input name="edit_ip_register" class="form-control" value="$edit_ip_register" readonly />
                            <small>IP - Registered</small>
                        </div>

                        <div class="col-md-6">
                            <input name="edit_ip_current" class="form-control" value="$edit_ip_current" readonly />
                            <small>IP - Current</small>
                        </div>

                        <div class="col-md-12"><br /></div>

                        <div class="col-md-6">
                            <input name="edit_credits" class="form-control" value="$edit_credits" />
                            <small>Credits</small>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <strong class="">
                        <i class="fa fa-id-badge"></i>
                        Staff page position
                    </strong>
                    <hr />
                    <form action="" method="post" class="row">
                        <div class="col-md-6">
                            <select name="pos" class="form-control">
                                <option value="190px 0px 0px 95px">1st seat</option>
                                <option value="175px 0px 0px 125px">2th seat</option>
                                <option value="160px 0px 0px 160px">3th seat</option>
                                <option value="145px 0px 0px 190px">4th seat</option>
                                <option value="130px 0px 0px 220px">5th seat</option>
                                <option value="130px 0px 0px 290px">6th seat</option>
                                <option value="140px 0px 0px 325px">7th seat</option>
                                <option value="155px 0px 0px 350px">8th seat</option>
								<option value="250px 0px 0px 180px">1st seat team</option>
								<option value="240px 0px 0px 205px">2st seat team</option>
								<option value="202px 0px 0px 275px">3st seat team</option>
								<option value="193px 0px 0px 300px">4st seat team</option>
                            </select>
                            <small>Location</small>
                        </div>
                        <div class="col-md-6">
                            <select name="dir" class="form-control">
                                <option value="1">1</option>
                                <option value="2">2</option>
                                <option value="2">3</option>
                                <option value="3">4</option>
                            </select>
                            <small>Direction</small>
                        </div>
                        <div class="col-md-12">
                            <hr />
                            <button type="submit" class="btn btn-success">
                                <i class="fa fa-save"></i>
                                Update
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <div class="card">
                <div class="card-body">
                    <strong class="">
                        <i class="fa fa-wrench"></i>
                        Tools
                    </strong>
                    <hr />
                    <form action="" method="post" class="row">
                        <?php if(Users::SessionHasRank(9)) { ?>
                            <div class="col-md-6">
                                <button type="submit" name="reset_password" value="$edit_id" class="btn btn-sm btn-block btn-primary">
                                    <i class="fa fa-key"></i>
                                    Reset Pass
                                </button>
                            </div>
                        <?php } ?>
                        <?php if(Users::SessionHasRank(10)) { ?>
                            <div class="col-md-6">
                                <button type="submit" name="toggle_miner" value="$edit_id" class="btn btn-sm btn-block btn-warning">
                                    <i class="fa fa-cogs"></i>
                                    Toggle Miner
                                </button>
                            </div>
                        <?php } ?>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>