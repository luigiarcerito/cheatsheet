# gcloud_cheatsheet

- [gcloud\_cheatsheet](#gcloud_cheatsheet)
  - [GENERAL](#general)
    - [list environment details](#list-environment-details)
    - [list configuration properties](#list-configuration-properties)
    - [edit configuration properties](#edit-configuration-properties)
  - [VM INSTANCES](#vm-instances)
    - [list VM instances](#list-vm-instances)
    - [list instance's details](#list-instances-details)
    - [start instances](#start-instances)
    - [stop instances](#stop-instances)
    - [connect via SSH](#connect-via-ssh)
  - [SNAPSHOT](#snapshot)
    - [list snapshot](#list-snapshot)
    - [create snapshot](#create-snapshot)
    - [delete snapshot](#delete-snapshot)
  - [DISK](#disk)
    - [list disk](#list-disk)
    - [create SSD from scratch](#create-ssd-from-scratch)
    - [create SSD from snapshot](#create-ssd-from-snapshot)
    - [delete disk](#delete-disk)
    - [attach disk as boot disk](#attach-disk-as-boot-disk)
    - [detach disk](#detach-disk)

## GENERAL

### list environment details

```sh
gcloud info
```

### list configuration properties

```sh
gcloud config list
```

### edit configuration properties

```sh
# set custom_ca_certs_file
gcloud config set core/custom_ca_certs_file C:\path\to\file\cert-file.pem
```

## VM INSTANCES

### list VM instances

```sh
gcloud compute instances list

# export to csv
gcloud compute instances list --format="csv(NAME,ZONE,MACHINE_TYPE,PREEMPTIBLE,INTERNAL_IP,EXTERNAL_IP,STATUS)" > C:\test\vm-list.csv

# sort by name
gcloud compute instances list --sort-by=name

# filter
gcloud compute instances list --filter="name~$INSTANCE_NAME" --sort-by=name

# get external IP
gcloud compute instances list --format="value(name, networkInterface[0].accessConfigs[0].natIP"

# format table with more info
gcloud compute instances list --format "table(status, name, zone.basename(), disks[].source.basename():label=DISK_SOURCE, disks[].deviceName, networkInterfaces[].networkIP, networkInterfaces[].accessConfigs[0].natIP)" --filter="name:$INSTANCE_NAME" --sort-by=name
```

### list instance's details

```sh
gcloud compute instances describe $INSTANCE_NAME --zone=$ZONE
```

### start instances

```sh
# start 
gcloud compute instances start $INSTANCE_NAME --zone $ZONE
```

### stop instances

```sh
# stop
gcloud compute instances stop $INSTANCE_NAME --zone $ZONE 
```

### connect via SSH

```sh
gcloud compute ssh $INSTANCE_NAME --zone=$ZONE
```

## SNAPSHOT

### list snapshot

```sh
gcloud compute snapshots list

# sort by creation
gcloud compute snapshots list --sort-by=creationTimestamp

# filter
gcloud compute snapshots list --filter="name~202405"
```

### create snapshot

```sh
# create
gcloud compute disks snapshots $DISK_NAME --snapshot-names $SNAPSHOT_NAME --zone $ZONE
```

### delete snapshot

```sh
# delete
gcloud compute snapshots delete $SNAPSHOT_NAME
```

## DISK

### list disk

```sh
gcloud compute disks list

# sort by creation
gcloud compute disks list --sort-by=creationTimestamp

# filter
gcloud compute disks list --filter="name~$DISK_NAME"
```

### create SSD from scratch

```sh
gcloud compute disks create $NEW_DISK_NAME --size $NEW_DISK_SIZE --type pd-ssd --zone $ZONE
```

### create SSD from snapshot

```sh
gcloud compute disks create $NEW_DISK_NAME --size $NEW_DISK_SIZE --type pd-ssd --source-snapshot $SNAPSHOT_NAME --zone $ZONE
```

### delete disk

```sh
gcloud compute disks delete $DISK_NAME --zone $ZONE
```

### attach disk as boot disk

```sh
gcloud compute instances attach-disk $INSTANCE_NAME --disk $NEW_DISK_NAME --zone $ZONE --boot
```

### detach disk

```sh
cloud compute instances detach-disk $INSTANCE_NAME --disk $DISK_NAME --zone $ZONE
```
