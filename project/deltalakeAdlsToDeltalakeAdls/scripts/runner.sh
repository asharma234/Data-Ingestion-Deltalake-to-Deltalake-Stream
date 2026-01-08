#!/bin/bash
v_JobName="STREAMING_XXX_XXX_XXX_EMO"
v_QueueName="root.grp_prd_xxx_cmp"
v_app_id=$(yarn application --list | grep -w "${v_JobName}.*${v_QueueName}"|awk '{print $1}')
if [ ! -z  "$v_app_id" ]; then
echo "WARNING:The ${v_JobName} ( ${v_app_id} ) is already running  state, so please stop it before restart."
exit;
else
sleep 4
v_app_id=$(yarn application --list | grep -w "${v_JobName}.*${v_QueueName}"|awk '{print $1}')
if [ ! -z  "$v_app_id" ]; then
echo "WARNING:The ${v_JobName} ( ${v_app_id} ) is already running  state, so please stop it before restart."
exit;
fi
fi
basePath=/hadoopfs/fs1/data0/sparkstreaming/loyalty
streamingLog=${basePath}/XXX_XXX_XXX/emo/scripts/streaming_XXX_XXX_XXX_emo.log
jar_name=XXX-XXX-XXX-lmoToEmo-build-stream-1.0.0.jar
[ -e ${streamingLog} ] && rm ${streamingLog}
echo jar ${jar_name}
echo ---------- starting -------------------
echo
keytab=${basePath}/conf/dev-env-XXX.keytab
keytab1=${basePath}/conf/XXX.keytab
[ -e ${keytab} ] && rm ${keytab} && rm ${keytab1}
hdfs dfs -copyToLocal hdfs:///user/XXX/XXX/XXX/dev-env-XXX.keytab ${basePath}/conf/.
mv ${basePath}/conf/dev-env-XXX.keytab ${basePath}/conf/XXX.keytab
hdfs dfs -copyToLocal hdfs:///user/XXX/XXX/XXX/dev-env-XXX.keytab ${basePath}/conf/.

echo ----------- kerberos initialized ------------------
echo
jarname=${basePath}/XXX_XXX_XXX/emo/jars/${jar_name}
[ -e ${jarname} ] && rm ${jarname}
echo ----------- deleted jar file in local location ------------------
echo
echo started copying latest jar from the hdfs location
hdfs dfs -copyToLocal hdfs:////user/XXX/XXX/conf/streaming/XXX_XXX_XXX_emo/${jar_name} ${basePath}/XXX_XXX_XXX/emo/jars/.
echo ---------- copied jar to local -------------------
echo
echo executing spark submit command
export HADOOP_CONF_DIR=/etc/hadoop/conf:/etc/hive/conf:/opt/cod--1f1862gu2fmxx/hbase-conf
export SPARK_CLASSPATH=/etc/hadoop/conf:/etc/hive/conf:/opt/cod--1f1862gu2fmxx/hbase-conf


 nohup /opt/cloudera/parcels/CDH/bin/spark3-submit --master yarn --deploy-mode cluster --jars /hadoopfs/fs1/data0/sparkstreaming/XXX/jars/delta-core_2.12-2.0.2.jar,/hadoopfs/fs1/data0/sparkstreaming/XXX/jars/delta-storage-2.0.2.jar --files /hadoopfs/fs1/data0/sparkstreaming/XXX/conf/prd-env-XXX.keytab,/hadoopfs/fs1/data0/sparkstreaming/XXX/XXX_XXX/lmo/conf/log4j.properties --conf 'spark.driver.memory=4G' --conf 'spark.executor.memory=6G' --conf 'spark.driver.cores=2' --conf 'spark.executor.cores=4' --conf 'spark.executor.instances=6' --conf 'spark.yarn.executor.memoryOverhead=1G' --conf "spark.eventLog.enabled=false" --conf "spark.broadcast.compress=true" --conf "spark.checkpoint.compress=true" --conf "spark.io.compression.codec=snappy" --conf 'spark.shuffle.service.enabled=true' --conf "spark.app.name=STREAMING_XXX_XXX_EMO" --conf 'spark.dynamicAllocation.enabled=false'  --conf "spark.checkpoint.compress=true" --conf "spark.hadoop.fs.hdfs.impl.disable.cache=true" --conf "spark.io.compression.codec=snappy" --conf "spark.driver.extraJavaOptions=-Djava.security.auth.login.config=jaas.conf -Dlog4j.configuration=log4j.properties" --conf "spark.executor.extraJavaOptions=-Djava.security.auth.login.config=jaas.conf -Dlog4j.configuration=log4j.properties" --conf spark.kerberos.access.hadoopFileSystems=abfss://workspaces@xxx.dfs.core.windows.net --class xxx.xxx.xxx.xxx.Driver ${jarname} "STREAMING_XXX_XXX_EMO" "abfss://XXX.dfs.core.windows.net/prod/lmo/xxx/XXX_XXX" "abfss://XXX.dfs.core.windows.net/prod/XXX/XXX/languages" "abfss://XXX.dfs.core.windows.net/prod/XXX/XXX/XXX_XXX" "abfss://XXX/prod/XXX/config/streaming-config/checkpoints/emo/XXX_XXX16" ${jarname} >> ${streamingLog} &

echo ---------- spark job started in the background -------------------
