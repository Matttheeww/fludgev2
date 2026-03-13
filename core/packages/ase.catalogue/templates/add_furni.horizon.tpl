<style>
    .not-so-long {
        max-height: 280px;
        overflow-y: scroll;
    }
</style>

<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item"><a href="/ase/catalogue">Catalogue</a></li>
    <li class="breadcrumb-item active">Add Furniture</li>
</ol>

<div class="container-fluid">
    <form action="" method="post" enctype="multipart/form-data" class="row">
        <div class="col-md-12">
            <div class="card">
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-12">
                            $Alert
                        </div>
                        <div class="col-md-3">
                            <div style="margin: 5px 0px 0px 0px;">
                                <button type="submit" class="btn btn-success">Save</button>
                                <a href="#" class="btn btn-primary">Default config</a>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <small>Upload an SWF file</small>
                            <input name="furniture_file" type="file" class="form-control-file" />
                        </div>
                        <div class="col-md-4">
                            <small>Hof Furni Icon</small><br />
                            <input name="furniture_icon_1" type="file" class="form-control-file float-left" />
                        </div>

                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card">
                <div class="card-body">
                    <div class="not-so-long">
                        <small>page_id</small>
                        <input name="page_id" class="form-control" placeholder="page_id" value="$page_id" required />
                        <br />
                        <small>catalog_name</small>
                        <input name="catalog_name" class="form-control" placeholder="catalog_name" value="$catalog_name" required />
                        <br />
                        <small>cost_credits</small>
                        <input name="cost_credits" class="form-control" placeholder="cost_credits" value="$cost_credits" required />
                        <br />
                        <small>cost_points</small>
                        <input name="cost_points" class="form-control" placeholder="cost_points" value="$cost_points" required />
                        <br />
                        <small>points_type ( 0 = credits / 1 = duckets / 5 = diamonds / 103 = event stars )</small>
                        <input name="points_type" class="form-control" placeholder="points_type" value="$points_type" required />
                        <br />
                        <small>amount</small>
                        <input name="amount" class="form-control" placeholder="amount" value="$amount" required />
                        <br />
                        <small>song_id</small>
                        <input name="song_id" class="form-control" placeholder="song_id" value="$song_id" required />
                        <br />
                        <small>limited_stack</small>
                        <input name="limited_stack" class="form-control" placeholder="limited_stack" value="$limited_stack" required />
                        <br />
                        <small>limited_sells</small>
                        <input name="limited_sells" class="form-control" placeholder="limited_sells" value="$limited_sells" required />
                        <br />
                        <small>extradata</small>
                        <input name="extradata" class="form-control" placeholder="extradata" value="$" />
                        <br />
                        <small>badge</small>
                        <input name="badge" class="form-control" placeholder="badge" value="" />
                        <br />
                        <small>club_only</small>
                        <input name="club_only" class="form-control" placeholder="club_only" value="0" required />
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card">
                <div class="card-body">
                    <div class="not-so-long">
                        <small>wall / room</small>
                        <select name="wall-room" class="form-control">
                            <option value="room" selected>room</option>
                            <option value="wall">wall</option>
                        </select>
                        <br />
                        <small>type</small>
                        <input name="type" class="form-control" placeholder="type" value="s" required />
                        <br />
                        <small>width</small>
                        <input name="width" class="form-control" placeholder="width" value="$width" required />
                        <br />
                        <small>length</small>
                        <input name="length" class="form-control" placeholder="length" value="$length" required />
                        <br />
                        <small>stack_height</small>
                        <input name="stack_height" class="form-control" placeholder="stack_height" value="$stack_height" required />
                        <br />
                        <small>allow_stack</small>
                        <input name="allow_stack" class="form-control" placeholder="allow_stack" value="$allow_stack" required />
                        <br />
                        <small>allow_walk</small>
                        <input name="allow_walk" class="form-control" placeholder="allow_walk" value="$allow_walk" required />
                        <br />
                        <small>allow_sit</small>
                        <input name="allow_sit" class="form-control" placeholder="allow_sit" value="$allow_sit" required />
                        <br />
                        <small>allow_lay</small>
                        <input name="allow_lay" class="form-control" placeholder="allow_lay" value="$allow_lay" required />
                        <br />
                        <small>allow_recycle</small>
                        <input name="allow_recycle" class="form-control" placeholder="allow_recycle" value="$allow_recycle" required />
                        <br />
                        <small>allow_trade</small>
                        <input name="allow_trade" class="form-control" placeholder="allow_trade" value="$allow_trade" required />
                        <br />
                        <small>allow_marketplace_sell</small>
                        <input name="allow_marketplace_sell" class="form-control" placeholder="allow_marketplace_sell" value="$allow_marketplace_sell" required />
                        <br />
                        <small>allow_gift</small>
                        <input name="allow_gift" class="form-control" placeholder="allow_gift" value="$allow_gift"  required />
                        <br />
                        <small>allow_inventory_stack</small>
                        <input name="allow_inventory_stack" class="form-control" placeholder="allow_inventory_stack" value="$allow_inventory_stack" required />
                        <br />
                        <small>interaction_type</small>
                        <input name="interaction_type" class="form-control" placeholder="interaction_type" value="$interaction_type" required />
                        <br />
                        <small>interaction_modes_count</small>
                        <input name="interaction_modes_count" class="form-control" placeholder="interaction_modes_count" value="$interaction_modes_count" required />
                        <br />
                        <small>vending_ids</small>
                        <input name="vending_ids" class="form-control" placeholder="vending_ids" value="$vending_ids" required />
                        <br />
                        <small>effect_id_male</small>
                        <input name="effect_id_male" class="form-control" placeholder="effect_id_male" value="0" required />
                        <br />
                        <small>effect_id_female</small>
                        <input name="effect_id_female" class="form-control" placeholder="effect_id_female" value="0" required />
                        <br />
                        <small>multiheight</small>
                        <input name="multiheight" class="form-control" placeholder="multiheight" value="0" />
                    </div>
                </div>
            </div>
        </div>
    </form>
</div>