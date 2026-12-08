Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744715;
	b=J3+ucDDDLFJfi07fb+u/2VgeI9jq3A4tH7D7O/VA5A5HgTpQhzX550WBu6IvUTICUpsy
	 q5YsOhBKAZR07CuwM253w4m/kELyAQn4v6hUqpAjgzLXEPUq3jQ+EeLt0daCcI0RyiRnJ
	 3GsgljB1hIipYiP+93ztxmfeYSJJtJp8GQBVNLJZXPDOCJgH4oqFWqAN5mPLSRI1duTe/
	 M8XMWMz6gOxprzmhTc0MbAmpxNh7TtmybYcBHBZ2m5EdXjc2KYzh7X/HZD78RSRSiIVYX
	 28acg+o9B1IdV7j+t0zB/N0V/W3Gam4MjM/iOiQmdjf4jciS859W1m8InNBs8ieuB1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WKLqCnAtRos0QmgcDow3q50s99FVLHxlpyF4rdfvV3I=;
	b=mEh2e8CI6xqdbsMFnr3NzYtGs6ot4loyOcuEHHZd0KhMeE1NgK8/jXrd1v9vB95KB9vu
	 7y+H71JuySs5Ns6UC2dEteTLmQquVpjDQLgt/YVCWEOP9BwJ7O2lhHqJTj9nkFhd6vhKw
	 IFxNqNNkjBoey/Dq3X2reje7aU3oQP4OM4zBS3MYRgMMjtdcH0de/Fr0hNwU8Jub+Evnz
	 /9CPA3Kj27HINbE+B9W3vMAt2Ucj/gLNsNkyslx5HYt39otH+GMxwzojnTZaxM/EclMXp
	 M4j+ggtxlInxMdiZsgbB2BZJ1VQlJc/kmG3Z9gFHhepwPaxHguNTAbR5C/ZJRnN1m2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mVZHa+6d;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9822A606A31D;
	Tue,  8 Dec 2026 15:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9822A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mVZHa+6d
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F0JVu1155154;
	Tue, 8 Dec 2026 15:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=WKLqCn
	AtRos0QmgcDow3q50s99FVLHxlpyF4rdfvV3I=; b=mVZHa+6dfq6eGuPmrkvP6S
	0E4uW46VuT0kfENj3+8ayhyM5huJmr475VRg71x85yXvW4cRgQcm3ZGOny4YteWf
	uQ6KElSM2stgXEE8VFiEefgH+4kRe6FF+KRhaDV97MgkLZZs1K7RVtc3zzHq7oTl
	/yq5zTvrrB3VmKCGzDLdlYwKVHf7DlUGm6HACmhceUuJpG9gTyoKhL3cTfJlEP8c
	zM/Mk+PzQbqpK4YOqOjVcqAEoa6Nx70GFPW+nhCO/6Cpuz7U7mQlKdoSrfJPKY0U
	L9g1swoPb66AGk8fXqy7sh99okh1nqwCicceOl9A+qV7C21HthZ1YKutn1Y4qIRQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78ub3qn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:45:13 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnMDu3548074;
	Tue, 8 Dec 2026 15:45:12 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavu1we-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:45:12 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8FjBHD50397632
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:45:11 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2687958051;
	Tue,  8 Dec 2026 15:45:11 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 40FC35805E;
	Tue,  8 Dec 2026 15:45:10 +0000 (GMT)
Received: from [9.61.8.178] (unknown [9.61.8.178])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 15:45:10 +0000 (GMT)
Message-ID: <5411bb18-6238-4d7d-9c7f-0724211256c4@linux.ibm.com>
Date: Tue, 8 Dec 2026 10:45:09 -0500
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
Subject: Re: [PATCH v2 1/7] s390/vfio-ap: Prevent passing unreset queues
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-2-jjherne@linux.ibm.com>
Content-Language: en-US
From: Anthony Krowiak <akrowiak@linux.ibm.com>
In-Reply-To: <20261208103550.408508-2-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NCBTYWx0ZWRfX4a2Uda10XcXH
 rSd/+KSYb/2eH3DUlLmTZumVZe1utfbkuqzhGTCawTe3WWusSSgG33riGrC7EGIhuzI/7s9g9pi
 x/THWToT3qzkGrcDx5p6pIQV1j3cxwIsFYiL9hgrf0AhpR2ljxVsbtzXm40kxNCzstqT+j07KI5
 lmhNMNnKW8mcUwKg889c2rTKWbr2ON+duiB9UIlqFo4BcFC6FVo2+Wmsw2MO5rktBmkR8UVA4yl
 FhQ/wYz6aT26Pm2HzeJzIcnLIJsj61SqVyMXlU3aR3+ojqU7DRWSPpGuf+cURWwuQtWrATqojdg
 OQpLmNzRuVeW07l8xVZVWvx7PC7y4RAddm+fBAGk2e+zqiojqxPnruYKL/CXvhveF45t/SezR1s
 aam5nFJVSKDZ01qjcdaM2VO4ulkvRct32/V4SPWuuEhDJ462Nuz0uZzmzmvfM50/A6YiQWzJ6mj
 NVF/biNwvmwQeR6yXWQ==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b182609 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=6hiz6lzfcawc85GjMsgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: I4_QhccHDsPVeeqM_XmIzj8LBOFYTeKj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NCBTYWx0ZWRfX1pVAINwp5Nw3
 NPjEbCxjLdFXueKc0YBkw3s+shyFm85ZFIOfCK4F0zhTyzEtBNDXa/yuWGYGOL4jFoqQ4z789zP
 f+1317utW6Fzmsv4Lez03ZdckdHRDlg=
X-Proofpoint-ORIG-GUID: I4_QhccHDsPVeeqM_XmIzj8LBOFYTeKj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080054



On 12/8/26 5:35 AM, Jason J. Herne wrote:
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

Barring any additional changes in response to AI bots:
Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>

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

