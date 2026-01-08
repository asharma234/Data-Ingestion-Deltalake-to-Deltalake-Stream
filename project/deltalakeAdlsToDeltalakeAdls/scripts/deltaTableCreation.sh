#/bin/bash
cd $(dirname $0)
kinit -kt /home/xxx/prd-env-xxx.keytab xxx@PRD-XXX.XXX-XXX.XXX.SITE
JOB_NAME=STREAMING_XXX_XXX_XXX_TABLE_CREATION_EMO
#count=`yarn application -list -appTypes SPARK -appStates RUNNING | grep -w $JOB_NAME | wc -l`
#if [ $count == 1 ]
#then
#echo "JOB $JOB_NAME IS ALREADY RUNNNING. EXITING WITHOUT STARTING."
#elif [ $count -gt 1 ]
#then
#echo "MULTIPLE JOB WITH NAME $JOB_NAME IS RUNNNING. KILL THE NON REQUIRED JOB. AT ONE POINT ONLY ONE JOB NEED TO RUN."
#else
#echo "JOB $JOB_NAME IS NOT RUNNNING. RESTARTING ... "
spark3-submit --master yarn --deploy-mode cluster --files /hadoopfs/fs1/data0/sparkstreaming/XXX/conf/prd-env-xxx.keytab --executor-memory 1G --driver-memory 1G --executor-cores 1 --driver-cores 1 --num-executors 1 --conf "spark.eventLog.enabled=false" --conf "spark.broadcast.compress=true" --conf "spark.checkpoint.compress=true" --conf "spark.io.compression.codec=snappy" --conf spark.dynamicAllocation.enabled=true --jars /hadoopfs/fs1/data0/sparkstreaming/XXX/jars/delta-core_2.12-2.0.2.jar,/hadoopfs/fs1/data0/sparkstreaming/XXX/jars/delta-storage-2.0.2.jar --conf "spark.checkpoint.compress=true" --conf "spark.io.compression.codec=snappy" --conf spark.kerberos.access.hadoopFileSystems=abfss://workspaces@XXX.dfs.core.windows.net --class com.xxx_xxx_xxx.CreateEMOTable /hadoopfs/fs1/data0/sparkstreaming/XXX/XXX_XXX_XXX/emo/jars/xxx-xxx-xxx-lmoToEmo-build-stream--1.0.0.jar "EMO_DELTA_TABLE_CREATION" "abfss://workspaces@XXX.dfs.core.windows.net/prod/XXX/data/XXX_XXX_XXX_emo"
#fi
