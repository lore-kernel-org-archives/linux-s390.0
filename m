Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014273;
	b=fte2GUhCtXbhDy0ruKaylnL/DxjYeah6+NB4+fboGdUoOyeYLrVmB7Kejs4W8BWS2nVS
	 W1qwv6+RYKNABsb521OffDqblescYst0Pihp2b6kJSqPuqUUxhJMVEhq8pZK8pIIvqcqR
	 O3RqZazpsN7llJhSsLb8lQZz6XzdwlcsRdDjPDn0ozhu+cktYD70/BjgNOCayK7RKQWem
	 4pr00jM4Rl1hhkx1X8Jx7AlQuPGyLHYK8q6q1Lw5qETbjAfx7hFJWtk8077Rl5PolrJjj
	 lgN2cG4DLw60ddoGjD7QGLjSEGxotuq1wr2CJ4Ym+NEasqASwi1dW+49AIzmez21+eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OZ4JTmEebfecusDibZHWxii0CCTe0LifSbGvLOApFO4=;
	b=b7yGIB1OYl7JMQRQ5jclSjWQJosBOyq2ZQPUqdGAtNJPViSz2FsoBdM/ccleLoJQfLOu
	 Z3uooi3MYOWaH7tx2Cijr9rGvsWvE1moQ7gB4B4ZUQbp/ZXJVXZw+JpdYsZa1Y2H+p+1c
	 L7vIwyxOSvw12vd9yL2dg/ln8S5/LT7+zTaTEPbyaVT5RgrlA9iOQi63O/zEuFPOu9hBV
	 NJHq46MEnw5r0puFYvzZsBT302Xfd4660SebK+Z8oR/ozcUPweQNvGWYfhh9qpDijLyWF
	 5LvyThVyPxiTC/XNrb6WfVgoZQyEwBsKm5mYVLCeGb3qXNt2IQVpOv0OHJ51I+T9gfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q54EztJQ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7047A606A69B;
	Fri, 11 Dec 2026 18:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7047A606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q54EztJQ
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0Epf1933652;
	Fri, 11 Dec 2026 18:37:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=OZ4JTm
	EebfecusDibZHWxii0CCTe0LifSbGvLOApFO4=; b=q54EztJQHqMxwfZehjaTHo
	7/kUC32hOAOHBFa9hMtvlytAGyOnaUxP+8jn7jtddupypqseUSTr5nZQRadT+dVj
	TcRgCXvwszDm/RbWnqRV8MDWKyKtlB8PRsTmJAKhaHY0Mml7BF4Tpvnzs09tesMs
	8EIBHD5Vd6t4rUnx+x3U1BnSWiE/qel5cYNyLGuRVCvAwFoRddXyB384xfwguXON
	IG1iAA3rJEtSsxozq7aMrp5rbokCTL4cHOvoADNDe02Eng1FQWZm1b8I28fr5dyk
	s+6rnj32D43CDFlv0tmdbW1KHahFkuWp6skGMynXQzvmWl3pkmJjz9Nq7aDqKKHQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qvtk8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:37:49 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4HRH688425;
	Fri, 11 Dec 2026 18:37:48 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxpjfm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:37:48 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBIblEp41484912
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:37:47 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2855E58059;
	Fri, 11 Dec 2026 18:37:47 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 00D6658053;
	Fri, 11 Dec 2026 18:37:46 +0000 (GMT)
Received: from [9.61.88.95] (unknown [9.61.88.95])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 18:37:45 +0000 (GMT)
Message-ID: <cab0e311-568c-4edf-9f27-fe20d6185a5b@linux.ibm.com>
Date: Fri, 11 Dec 2026 13:33:48 -0500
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
To: Anthony Krowiak <akrowiak@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-4-jjherne@linux.ibm.com>
 <02be0cc7-335a-4bf0-bb10-2dfc26066fc6@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <02be0cc7-335a-4bf0-bb10-2dfc26066fc6@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX32UfzYaXii/p
 y1ZD4aGVjDV28YXmuOZJkLYL9if7jwdjKvZlp8pZvCpFgnusY4C4Kv9E8agLYgTD5xGmuo5Rkg8
 hRs1wimRD+hGfz5rcCHvoJthi1oZHnQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX8Q2K5E7hZsIn
 WiFX4wppLg2eCtC/vq4JDANStvHpmbrW234Im0pCLjZxNeMK/EAc90vRLSxG8k5vi9PT906LM0W
 0ah54eutZIUlFD5z4jm3Q2S0OqqFxXp9AGj92pgLmig92f6BDsLHkDwBfgfGO67mbXtf887JIIB
 Re7q9HGhTt9L8wFj9hae6atq0KLEfikCBhyUHkCNbUF0CZIBXJFjMZ4zDjDfelSQ1jlhMMPPF4F
 j0BSswsP8RGSsdY5yQ59FoEeOOoyMRobBptIfK1lnDVr9kQLQVDxqY2Bj1tYzF7ohrDqyEZXGnM
 WSLDiXSJc9+s69DFmJ5tjPgKfuz9B5yVNYHy0l6AhgH/Wl7vKpNbQK1gPqvNkV+AL+w01vrIWsj
 plBan4oZFjegArUepL1U43x50Ht7SQ==
X-Proofpoint-GUID: OngPyLiKtAiFtyWLM4m2OJvE4yJUVRDj
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1c42fd cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=eaHSZy1arOJnCgee4bUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: OngPyLiKtAiFtyWLM4m2OJvE4yJUVRDj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 adultscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612110073



On 12/8/26 5:29 PM, Anthony Krowiak wrote:
> 
> 
> On 12/8/26 5:35 AM, Jason J. Herne wrote:
>> apq_reset_check() TAPQ polls the queue until reset/zeroize is confirmed.
>> Commit dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue
>> reset to complete") removed the time limit, because the architecture
>> defines no upper bound for a RAPQ/ZAPQ and giving up early and freeing 
>> the
>> AQIC resources could let a still-active queue write to a reused NIB page.
>>
>> That left the loop with no exit if the reset never completes. This can
>> happen when TAPQ keeps returning a busy/reset-in-progress response, or
>> when the ZAPQ is repeatedly rejected with reset-in-progress or
>> state-change-in-progress (or the queue keeps reporting an asynchronous
>> association failure) and is reissued on every pass. The work item then
>> spins forever, and anything that flushes it, such as
>> vfio_ap_mdev_reset_queues() and vfio_ap_mdev_reset_qlist(), waits
>> forever with it.
>>
>> Give up after 2 seconds. A timeout does not confirm the queue was
>> reset, so do not free the AQIC resources, which leaks the pinned NIB page
>> rather than risk a write to memory that has been reused.
>> Record the last TAPQ status in q->reset_status, substituting
>> AP_RESPONSE_BUSY if it was AP_RESPONSE_NORMAL, so the queue is not
>> considered passable and the reset callers report -EIO.
>>
>> This keeps the original safety property (never free resources for a queue
>> whose reset is unconfirmed) while removing the hang.
>>
>> Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for 
>> queue reset to complete")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
>> ---
>>   drivers/s390/crypto/vfio_ap_ops.c | 15 +++++++++++++++
>>   1 file changed, 15 insertions(+)
>>
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/ 
>> vfio_ap_ops.c
>> index dfb3928d4dc2..39bf15480437 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
>> @@ -31,6 +31,7 @@
>>   #define AP_QUEUE_IN_USE "in use"
>>   #define AP_RESET_INTERVAL        20    /* Reset sleep interval 
>> (20ms)        */
>> +#define VFIOAP_RESET_TIMEOUT        2000    /* Max wait for reset to 
>> complete (2s)    */
>>   static int vfio_ap_mdev_reset_queues(struct ap_matrix_mdev 
>> *matrix_mdev);
>>   static int vfio_ap_mdev_reset_qlist(struct list_head *qlist);
>> @@ -1982,6 +1983,20 @@ static void apq_reset_check(struct work_struct 
>> *reset_work)
>>       q = container_of(reset_work, struct vfio_ap_queue, reset_work);
>>       memcpy(&status, &q->reset_status, sizeof(status));
>>       while (true) {
>> +        if (elapsed >= VFIOAP_RESET_TIMEOUT) {
>> +            /*
>> +             * Reset timed out. The queue could still be active so
>> +             * leak AQIC resources rather than risk wild DMA write.
>> +             */
>> +            pr_warn_ratelimited("Reset timed out for APQN %02x.%04x: 
>> leaking NIB page to prevent host crash\n",
>> +                        AP_QID_CARD(q->apqn),
>> +                        AP_QID_QUEUE(q->apqn));
>> +            memcpy(&q->reset_status, &status, sizeof(status));
>> +            if (!q->reset_status.response_code)
>> +                /* Record BUSY status so queue is not passable. */
>> +                q->reset_status.response_code = AP_RESPONSE_BUSY;
>> +            return;
>> +        }
> 
> I still have a concern with placing the timeout check at the top of the 
> loop.
> 
> Consider what happens when apq_status_check() returns -EAGAIN
> on the timeout iteration:
> 
> If the code re-issues ap_zapq() and it succeeds, it sets
> q->reset_status.response_code = 0 (initiated).
> It hits continue, looping back to the top where
> elapsed >= VFIOAP_RESET_TIMEOUT is immediately triggered.
> It exits without ever calling msleep() or ap_tapq() to verify the
> new ZAPQ completed successfully. Because reset_status.response_code is 0
> from the ZAPQ, you have to artificially override it with
> q->reset_status.response_code = AP_RESPONSE_BUSY. Furthermore, an
> asynchronous zeroization was just initiated, but the worker exits
> immediately and leaks the AQIC resources.
> 
> I think checking for timeout after evaluating the TAPQ status, but 
> before re-issuing ap_zapq() is cleaner and resolves the issue
> of freeing AQIC resources when a ZAPQ succeeds. I suggest:
> 
> 1. Call msleep(), ap_tapq() and apq_status_check() at the start of the
>     loop.
> 2. If ret == 0 or ret == -ENODEV, free the AQIC resources and return
>     immediately.
> 3. If ret == -EIO, record status and return immediately.
> 4. If ret is -EBUSY or -EAGAIN, check
>     if (elapsed >= VFIOAP_RESET_TIMEOUT):
>     * If timed out, record the actual TAPQ error status and return
> 5. If time remains (elapsed < VFIOAP_RESET_TIMEOUT) and ret == -EAGAIN,
>     re-issue ap_zapq() and continue to the next iteration.
> 
> This ensures:
> 
> * A reset that completes on the final cycle is always recognized.
> * No orphaned ZAPQ is initiated right as time expires.
> * reset_status always holds the real TAPQ status
> 
> 
> 
>>           msleep(AP_RESET_INTERVAL);
>>           elapsed += AP_RESET_INTERVAL;
>>           status = ap_tapq(q->apqn, NULL);
> 

I was attempting to minimize code changed here, but after actually 
making this change I believe the little bit of extra churn to be worth 
it. This is a better algorithm. Fixed in v3.
