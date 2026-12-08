Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768966;
	b=p9l5R6MkRa0s9M2c7tr0kh0c2o63k7gqezVgq+19QwIBkUA1CHcUffwy5gh9dIUjwsIq
	 M08kLnoHzgHbvPd/XiDDpM31cVyRKgVbPWWndb6UZdJ+TKy0g6XM5xI2o++lAwUnZ8gCz
	 i6CQPfeEGT6WW6F0vboweyElabp11VpMeou9jbIabC7n0UgrOIN6j6zJbvtIMlbxiHJco
	 XQEary4BLLrF3KaCAcPn9Qb99vhh8FnbAyObR0PtfMiMFNatK7LCnQb0wOGOPYOCUx3YZ
	 FPnapDJbju5FZZCLHhFXDeoR1PcQAD3IZp33WKbLH0X8D/CisDYAYrIHQ1voqF2SBbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7HnkyN+K9jL++6SatfG97DESVxe2++bgNhYc2GfzjW8=;
	b=Udi2z3xvEHTJ+qBCLH9fFAJNYTW9ZV+pSQYEKfbfVVc74t+Jq2vqz+PFsaTO2UKTnaZR
	 /70kQ1ItLqkKadF8zevYLYdQZ20TEGLiU+4XbYp5SJTPsOOj+UUyt7h6IE9MRCNSWnyai
	 Q6Lw+K86+SSVgZaJTqfLSHEBzaI3PG8r34wPkfi15fUeDaK4Vmyr5n9nJZZjP8Iw2QQEr
	 3QEPxvfriBo3h8k5QCavGuY+Y1GowOndSLT7Y0D5VC+LpgtTegEjuD6JtVPKYizo515wO
	 /aKZ6lZO4IcyWutAnvwPAdlvaLjgZ0GByRFx0e81+zclJFubrZgOduNklRaU/L08EHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OM18Rc06;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC6D606A31D;
	Tue,  8 Dec 2026 22:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OM18Rc06
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8L09Xf246312;
	Tue, 8 Dec 2026 22:29:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=7HnkyN
	+K9jL++6SatfG97DESVxe2++bgNhYc2GfzjW8=; b=OM18Rc06/WmmqtIqrkjox8
	zVt1ko2Uf2OhwC1To6lxM85v4qyn1tpF1WCBji6nj0MGe+xKwfa9qK8VOPB1BIl0
	UsIIfIcwebYp7KNz+1ufZBsZzQxuIJq22/HBlg2AYIZiuucthIGEhks6e/X4TXzh
	TEUAQn4VUt4tvJs0Qib7Wv6U5Dh81X3NWUo0Rp4u0lImNSuNyuuO4Tca+8ZFIRze
	ycPLpxWS+hhXptWhKUvaqn+0fw8ZEjLKrqYWBbpKs+IVUCuKVnLaA9IyuYDjcQLe
	DjLOklsuoMS3v/DxKG9d0pX2pPOw4PGV7tu7FaK2vC4Q362apaxkdnR95Zhw2ybg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qrevc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 22:29:24 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KnGUi523599;
	Tue, 8 Dec 2026 22:29:23 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6jdk6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 22:29:23 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8MTMCq12649098
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 22:29:22 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0AE5E58062;
	Tue,  8 Dec 2026 22:29:22 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3C9505805E;
	Tue,  8 Dec 2026 22:29:21 +0000 (GMT)
Received: from [9.61.161.8] (unknown [9.61.161.8])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 22:29:21 +0000 (GMT)
Message-ID: <02be0cc7-335a-4bf0-bb10-2dfc26066fc6@linux.ibm.com>
Date: Tue, 8 Dec 2026 17:29:20 -0500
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
Subject: Re: [PATCH v2 3/7] s390/vfio-ap: bound the wait for queue reset
 verification
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-4-jjherne@linux.ibm.com>
Content-Language: en-US
From: Anthony Krowiak <akrowiak@linux.ibm.com>
In-Reply-To: <20261208103550.408508-4-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: sj7M3T_yKTXLw2MbKCVQR4DtrUtzJ2j_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MCBTYWx0ZWRfX8+X3Z+izhyzD
 vVZB5znX+iQH912tVtiZu5MEaGt+vu77HbvhkaDZC/cSNbG8CRwljFLOlhcOPWDRcFYky07JOp4
 UAR6Spw7UTnZpPeWHL7GpeAx41Yb1v/Vao5Vqx710RVsyUv3erKc3QRt3YIMe18hVHWWLfwmfAq
 fR0Ga0ED9Yc1tgGjwJUgMNQQuJkg5tlLgzjFwWDo/7K+PQBq3i/09lOs/ha2X/oIja7MTn/7Wsd
 ivVpCNZxtcJumWipzWSaarxSWKdSd5HGu4cueaTXIlVnG3JuIIy5bNlTbu105RuFo8Rj7Gty7hS
 OoF2i6ycb67T4frIczjinkjwHTRcS11OILeduKHm86oDi1uOWyyn4WYZEYSUaPA0xDL2GzNcUfA
 Gh5Pu3dLcVul+eG7os7THEpjfds0Hlk/H3F26a0STj0r8phpqll1Xw/VKwMnQdxS4kOR8iDU5t+
 3gXPBIciUsfH6JOTtRQ==
X-Proofpoint-ORIG-GUID: sj7M3T_yKTXLw2MbKCVQR4DtrUtzJ2j_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MCBTYWx0ZWRfXzHFouNOhT2U4
 aSbeBNR6F2hxA7czIO2SntN6sJIC8iPoHMJXZ7ZHwTexcdM0zZ/fbQAxEgLsdUmL1Fjw/BRuZfr
 bRU3PwnQUMlLOR/tv+uf6/bTjENOGwk=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1884c4 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=QuxrKLKGPk0XRHWkT4sA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080080



On 12/8/26 5:35 AM, Jason J. Herne wrote:
> apq_reset_check() TAPQ polls the queue until reset/zeroize is confirmed.
> Commit dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue
> reset to complete") removed the time limit, because the architecture
> defines no upper bound for a RAPQ/ZAPQ and giving up early and freeing the
> AQIC resources could let a still-active queue write to a reused NIB page.
> 
> That left the loop with no exit if the reset never completes. This can
> happen when TAPQ keeps returning a busy/reset-in-progress response, or
> when the ZAPQ is repeatedly rejected with reset-in-progress or
> state-change-in-progress (or the queue keeps reporting an asynchronous
> association failure) and is reissued on every pass. The work item then
> spins forever, and anything that flushes it, such as
> vfio_ap_mdev_reset_queues() and vfio_ap_mdev_reset_qlist(), waits
> forever with it.
> 
> Give up after 2 seconds. A timeout does not confirm the queue was
> reset, so do not free the AQIC resources, which leaks the pinned NIB page
> rather than risk a write to memory that has been reused.
> Record the last TAPQ status in q->reset_status, substituting
> AP_RESPONSE_BUSY if it was AP_RESPONSE_NORMAL, so the queue is not
> considered passable and the reset callers report -EIO.
> 
> This keeps the original safety property (never free resources for a queue
> whose reset is unconfirmed) while removing the hang.
> 
> Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue reset to complete")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
> ---
>   drivers/s390/crypto/vfio_ap_ops.c | 15 +++++++++++++++
>   1 file changed, 15 insertions(+)
> 
> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
> index dfb3928d4dc2..39bf15480437 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> @@ -31,6 +31,7 @@
>   #define AP_QUEUE_IN_USE "in use"
>   
>   #define AP_RESET_INTERVAL		20	/* Reset sleep interval (20ms)		*/
> +#define VFIOAP_RESET_TIMEOUT		2000	/* Max wait for reset to complete (2s)	*/
>   
>   static int vfio_ap_mdev_reset_queues(struct ap_matrix_mdev *matrix_mdev);
>   static int vfio_ap_mdev_reset_qlist(struct list_head *qlist);
> @@ -1982,6 +1983,20 @@ static void apq_reset_check(struct work_struct *reset_work)
>   	q = container_of(reset_work, struct vfio_ap_queue, reset_work);
>   	memcpy(&status, &q->reset_status, sizeof(status));
>   	while (true) {
> +		if (elapsed >= VFIOAP_RESET_TIMEOUT) {
> +			/*
> +			 * Reset timed out. The queue could still be active so
> +			 * leak AQIC resources rather than risk wild DMA write.
> +			 */
> +			pr_warn_ratelimited("Reset timed out for APQN %02x.%04x: leaking NIB page to prevent host crash\n",
> +					    AP_QID_CARD(q->apqn),
> +					    AP_QID_QUEUE(q->apqn));
> +			memcpy(&q->reset_status, &status, sizeof(status));
> +			if (!q->reset_status.response_code)
> +				/* Record BUSY status so queue is not passable. */
> +				q->reset_status.response_code = AP_RESPONSE_BUSY;
> +			return;
> +		}

I still have a concern with placing the timeout check at the top of the 
loop.

Consider what happens when apq_status_check() returns -EAGAIN
on the timeout iteration:

If the code re-issues ap_zapq() and it succeeds, it sets
q->reset_status.response_code = 0 (initiated).
It hits continue, looping back to the top where
elapsed >= VFIOAP_RESET_TIMEOUT is immediately triggered.
It exits without ever calling msleep() or ap_tapq() to verify the
new ZAPQ completed successfully. Because reset_status.response_code is 0
from the ZAPQ, you have to artificially override it with
q->reset_status.response_code = AP_RESPONSE_BUSY. Furthermore, an
asynchronous zeroization was just initiated, but the worker exits
immediately and leaks the AQIC resources.

I think checking for timeout after evaluating the TAPQ status, but 
before re-issuing ap_zapq() is cleaner and resolves the issue
of freeing AQIC resources when a ZAPQ succeeds. I suggest:

1. Call msleep(), ap_tapq() and apq_status_check() at the start of the
    loop.
2. If ret == 0 or ret == -ENODEV, free the AQIC resources and return
    immediately.
3. If ret == -EIO, record status and return immediately.
4. If ret is -EBUSY or -EAGAIN, check
    if (elapsed >= VFIOAP_RESET_TIMEOUT):
    * If timed out, record the actual TAPQ error status and return
5. If time remains (elapsed < VFIOAP_RESET_TIMEOUT) and ret == -EAGAIN,
    re-issue ap_zapq() and continue to the next iteration.

This ensures:

* A reset that completes on the final cycle is always recognized.
* No orphaned ZAPQ is initiated right as time expires.
* reset_status always holds the real TAPQ status



>   		msleep(AP_RESET_INTERVAL);
>   		elapsed += AP_RESET_INTERVAL;
>   		status = ap_tapq(q->apqn, NULL);

