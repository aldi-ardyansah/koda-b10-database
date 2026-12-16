-- $1 start timestamp, $2 end timestamp.
SELECT COUNT(*) FILTER(WHERE due_at IS NOT NULL) total_reports_with_sla,
 COUNT(*) FILTER(WHERE status IN('resolved','closed') AND updated_at<=due_at)
   completed_within_sla,
 COUNT(*) FILTER(WHERE status IN('resolved','closed') AND updated_at>due_at)
   completed_after_sla,
 ROUND(100.0*COUNT(*) FILTER(WHERE status IN('resolved','closed') AND updated_at<=due_at)/
       NULLIF(COUNT(*) FILTER(WHERE status IN('resolved','closed')),0),2)
   on_time_completion_percentage,
 AVG(EXTRACT(EPOCH FROM(updated_at-created_at))/3600.0)
   FILTER(WHERE status IN('resolved','closed')) average_resolution_hours
FROM reports WHERE due_at IS NOT NULL AND created_at>=$1 AND created_at<$2;
