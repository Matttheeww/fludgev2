<div class="container">
    <div class="row">
        <div class="col-md-12">
            <br /><br /><br /><br />
        </div>

        <div class="col-md-4"></div>

        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    $Alert
                    <form action="" method="post">
                        <center>
                            <img src="$QRCode"/>
                        </center>
                        <br />
                        <input type="hidden" name="secret_key" value="$Secret" />
                        <div class="input-group mb-3">
                            <input name="auth_code" type="text" class="form-control" placeholder="Auth code...">
                            <div class="input-group-append">
                                <button class="btn btn-primary" type="submit" id="button-addon2">Submit</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-4"></div>

    </div>
</div>