Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335036;
	b=uXWueM84iLraMiv1y3myz0sniTqz+S7jCbBcplw+29gvjRYm36hl3PS/c2PTDcPoTn7O
	 z4sTAIYOx87ZxbCwaW3X53R25BS8EfC2aOM708mX4pGe0Cm41oOMPblTKjKtSlFFlx0Dm
	 tox9iGgrxckgwluU5hV+MgL1PpbBBMjcHk0msugUxD9yzu1vmR+M6othsppG1LOs82Gm5
	 ROiJXL3b2rCvLOXkzxE3ugYERNweFCcMva+EEKPxquHqsmx/8N8hEFoxBDqiijNC/CURY
	 emCF8o7iBFYD3/84SbJKYu1smXvsGjURVV5QhbF4k3fTj45IysjcaqS+kjrmwCk8aLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335036;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6rysAF2lICuHHoZlv4VYLnxtk4CEv1rANmIQMwW5PUY=;
	b=nbpjAwpt2g3Rwy2jj5u2BL9zXa3HQmjBT7SkY1LVJSQy4sR6r3ISATysyEbMBNUeKOTo
	 1QwpT/kIZ2rpbSIjFSSJtlvhqVx6IJCE4HteQPIOShbmHi0QTOIU9A34OGT6MAgmjXZiE
	 c8L+e/3QxQeUUzysa5Mx/inog4iO8iagGpQ4UYRPhJJjSSBoaoAdli0CYRsx1bMFN+DRO
	 hu2JmcUCrW/pKZ/nhdLZvM+EVReYIhSax/SjPx7tyILnlMTCJkoXZMgZxRmUGB+Y49/W7
	 Uk52tmKcmQjWH9vzuZJz+r2DjCsYUW8jLeZAHTXvYwy5hozL6yvZ7Em0+n7ZXo+sNuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QjZ44OyB;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BDA606A31D;
	Tue, 15 Dec 2026 11:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QjZ44OyB
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UGie3483028;
	Tue, 15 Dec 2026 11:43:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=6rysAF
	2lICuHHoZlv4VYLnxtk4CEv1rANmIQMwW5PUY=; b=QjZ44OyBxQqCAxnSrPSi3z
	qmrTJXTuuwc/MWa83GR7bWpElTAfGRtPsfhcM0HPKbsT4ItEoYafKxe6D3opIhVj
	hfV5K03823nuglY8argXVfDgjtZnVD/39qVYTrQVtSMJIrFMotLbVeNmOczJj+R2
	oRUDbyouQQrGmFDULXsArpw0mCQJUa+SRDC7W+TToNAs79Ut7MYfLWCKh9TSrP7b
	6WI2q0qSSkJakY6Bxunb+CGN9odxwMfPV5Z61cZaZJ3ANhTsDXWTyJFqLwFuwfVW
	SnC+TSd5uwfUJO8+8lnuGIHePntN0fi4cyhG/xFjvRF87YMDh5lfVT9v2jEiQfpQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw6yfy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:43:55 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFBRfDF2280245;
	Tue, 15 Dec 2026 11:43:54 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4pt81u9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:43:54 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFBhri330868220
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 11:43:53 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5CF975805A;
	Tue, 15 Dec 2026 11:43:53 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AF4BD5805C;
	Tue, 15 Dec 2026 11:43:50 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 11:43:50 +0000 (GMT)
Message-ID: <05bfc2fe-8387-4a95-9f57-5b5811dcf8b8@linux.ibm.com>
Date: Tue, 15 Dec 2026 12:43:49 +0100
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/7] s390/vfio-ap: Prevent passing unreset queues
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-2-jjherne@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261211183954.526982-2-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b2127fb cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=6hiz6lzfcawc85GjMsgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: PlOwWMolDnf-stJOwzIAdzRZXtvowzCZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfXy7z//E7rh9ae
 B6spqd6bkZEhrIq4HMZvXLYQafb+sOPKlhLFOWghlPCHhtSgapJ+9O+72sxSpago7ZkLv0wZXBi
 hz0ahVJEFZDpvKZ38Sy1UJYE37HsIEE=
X-Proofpoint-GUID: PlOwWMolDnf-stJOwzIAdzRZXtvowzCZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX6cU0m0ejcY0F
 xvtpjYot5plXhyRdl6wpEN7GtqsjFzve0MN18RwDCqyX8doMZKCC/lXRhVyC0ir0W32rsbRZSSv
 2H1z8PpEajRHN9hvRD7Py2YhIPcwn6VR0mnbJrE87DMkY+FrikhTFXOjT75tFUogiYhbgUJAaFE
 9jXApunwaCH33owxMM3Qb/ivUnztTlUvSINi9mRBrcruZBxoiM6n4/AOPzUYlcrxwACxRQ7XP6l
 Athq6CfTRjgk4OgX3oXEsgqClZYAE/V4zZlNL4rN3Bksn0YzSHXsMKJUKP4i1LAsXY1/PWl2uIj
 rRIlTX3PN2akaL13Hg3cKy741c6N9dCcs6XTDMB3lRzMuA6xBkSkrReT2z3aDtsVqmpnnqZnDDi
 S7uAsjMGCyVbshgRAf1NaqmTBA7iAc6hUgt8xHTuseSKMk35DHdLNzcU+2YWQ4LLp1ne+gYdnin
 bowvQT82glDU7cZuErA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150045



Am 11.12.26 um 19:39 schrieb Jason J. Herne:
> vfio_ap_mdev_reset_queues() and _queue_passable() use q->reset_status
> to decide whether a queue was reset and may be passed to a guest.
> apq_reset_check() can leave the status from the initial ZAPQ (usually
> AP_RESPONSE_NORMAL) in place when the reset is not confirmed, so an
> unreset queue looks reset. Fix the cases where this happens:
> 
>   - TAPQ returns an invalid response code (-EIO), or
>     AP_RESPONSE_Q_NOT_AVAIL (-ENODEV, e.g. ZAPQ rc 00 then TAPQ rc 01):
>     the worker returns without saving the TAPQ status. Save it. In the
>     -EIO case the AQIC resources are still intentionally leaked, since
>     it is unknown whether the queue can still write to the NIB. Not
>     saving the status on -EIO predates the DECONFIGURED and
>     CHECKSTOPPED handling below. Q_NOT_AVAIL was an -EIO case until
>     it was given its own -ENODEV return, which also did not save the
>     status.
> 
>   - AP_RESPONSE_DECONFIGURED and AP_RESPONSE_CHECKSTOPPED are treated
>     as success by apq_status_check(), but neither confirms a zeroize:
>     all status bits are zero for these codes and a checkstop resets the
>     queue rather than zeroizing it. Return -ENODEV for them so the
>     worker frees the AQIC resources (the queue can no longer write to
>     the NIB) and saves the status.
> 
> Make _queue_passable() accept only AP_RESPONSE_NORMAL, so deconfigured
> and checkstopped queues are no longer passed to a guest. This drops
> the policy of passing such queues through, introduced by commit
> a681226c675c. This change is meant to avoid possible data leaks.
> 
> Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue reset to complete")
> Fixes: a681226c675c ("s390/vfio-ap: handle hardware checkstop state on queue reset operation")
> Fixes: 65e05ec252a9 ("s390/vfio-ap: fix KVM GISC and page leak when queue removed from host config")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
> Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>


With this patch a queue whose last reset returned DECONFIGURED or CHECKSTOPPED is
no longer passable, so if that reset happened while the adapter was configured off
or checkstopped (e.g. during a guest reboot), will the adapter come back to the
running guest once it is configured on or recovers, or does it stay filtered until
the next successful reset plus a re-filter, i.e. in practice until the guest is
restarted?

In any case this is likely still the right change for data security reasons.

Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>



> ---
>   drivers/s390/crypto/vfio_ap_ops.c | 27 +++++++++++++++++++++++----
>   1 file changed, 23 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
> index 373ce574c431..10430b9446db 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> @@ -694,8 +694,6 @@ static bool _queue_passable(struct vfio_ap_queue *q)
>   
>   	switch (q->reset_status.response_code) {
>   	case AP_RESPONSE_NORMAL:
> -	case AP_RESPONSE_DECONFIGURED:
> -	case AP_RESPONSE_CHECKSTOPPED:
>   		return true;
>   	default:
>   		return false;
> @@ -1927,9 +1925,20 @@ static int apq_status_check(int apqn, struct ap_queue_status *status)
>   {
>   	switch (status->response_code) {
>   	case AP_RESPONSE_NORMAL:
> +		/* TAPQ => AP_RESPONSE_NORMAL means reset/zero complete. */
> +		return 0;
>   	case AP_RESPONSE_DECONFIGURED:
>   	case AP_RESPONSE_CHECKSTOPPED:
> -		return 0;
> +		/*
> +		 * The queue is non-operational: interrupts are not possible so
> +		 * AQIC resources can be safely freed. However, zeroization
> +		 * cannot be confirmed because all status bits are zeroed when
> +		 * these response codes are returned. There is no way to
> +		 * distinguish a zeroized queue from one that has not been
> +		 * zeroized. Return -ENODEV to signal that AQIC resources should
> +		 * be freed but that zeroization has not been confirmed.
> +		 */
> +		return -ENODEV;
>   	case AP_RESPONSE_RESET_IN_PROGRESS:
>   	case AP_RESPONSE_BUSY:
>   		return -EBUSY;
> @@ -1969,9 +1978,19 @@ static void apq_reset_check(struct work_struct *reset_work)
>   		elapsed += AP_RESET_INTERVAL;
>   		status = ap_tapq(q->apqn, NULL);
>   		ret = apq_status_check(q->apqn, &status);
> -		if (ret == -EIO)
> +		if (ret == -EIO) {
> +			/*
> +			 * Invalid TAPQ response code. It is unknown whether the
> +			 * queue can still write to the NIB, so leak the AQIC
> +			 * resources rather than let the NIB page be reused.
> +			 * Record the status so the queue is not passable.
> +			 */
> +			memcpy(&q->reset_status, &status, sizeof(status));
>   			return;
> +		}
>   		if (ret == -ENODEV) {
> +			/* Record the status so the queue is not passable. */
> +			memcpy(&q->reset_status, &status, sizeof(status));
>   			vfio_ap_free_aqic_resources(q);
>   			return;
>   		}

