<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item active">All $Sitename(s)</li>
</ol>

<div class="container-fluid">
    <div class="card">
        <div class="card-body">
            <table id="table" class="table table-striped table-bordered" width="100%" style="overflow-x: scroll" cellspacing="0">
                <thead>
                <tr>
                    <th width="1px;">ID</th>
                    <th>Username</th>
                    <th>Current IP</th>
                    <th>Rank</th>
                    <th>VIP Since</th>
                    <th>Online</th>
                    <th>Options</th>
                </tr>
                </thead>
                <tbody>
                <?php
                $SQL1 = CMS::$SQL->Query("SELECT * FROM users");
                while ($SQL1R = $SQL1->fetch_object()) {
                    if($SQL1R->online == '1') {
                        $online = 'Yes';
                    } else {
                        $online = 'No';
                    }

                    if($SQL1R->rank == '3') {
                        $vip_since = $SQL1R->vip_since;
                    } else {
                        $vip_since = 'NOT VIP';
                    }

                    echo '
                         <tr>
                            <td>'.$SQL1R->id.'</td>
                            <td>'.$SQL1R->username.'</td>
                            <td>'.$SQL1R->ip_current.'</td>
                            <td>'.Users::rankName($SQL1R->rank).'</td>
                            <td>'.$vip_since.'</td>
                            <td>'.$online.'</td>
                            <td>
                                <a href="/ase/users/edit/'.$SQL1R->id.'" class="btn btn-sm btn-primary">
                                    <i class="fa fa-pencil-alt"></i> Edit
                                </a>
                            </td>
                        </tr>';
                }
                ?>
                </tbody>
            </table>
        </div>
    </div>
</div>