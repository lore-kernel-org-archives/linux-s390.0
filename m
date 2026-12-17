Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495440;
	b=LalCo6VMuta6rQGHkzU4specXyNRwM38t4DG+bL3qiCufEnjhq0RbNNpQJw8iUw3w5OW
	 EewEJc0smJtEQxf/0ly9PKiGwI1QJF9KtybDQMsmjiX6TWtK98Yv6vIImucx1rGfKXu68
	 1r/JbBorC/FgNP+U7VDZLlAKBujAikRccH/HlYUVOHOljJYevYw47xMSs29j5MFyoYDCg
	 k6bSfZgLZMZQzkNPA2nnCKL26+dokqXHe2TbYUkYaXUHhgye1aMjtydJduKRsmc8DRM3o
	 vYdEHafidwDzVKdRLb6h3uzCCbsyy4IXzjmLRPusz141u5AGnTfosn7om0W8jThMdYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bw8Ruo9O7HI5SuX3TbCFQDe761n3EgbMMl8TOaS22ss=;
	b=w7I9XOcRiu95BcB9JnW8T5yWzpueYZgEWf0Nnjt8/1/N84ZCIr7ujwR+RvZefKMu0eaV
	 NuapBVRkKv1w5iwL2O93vPUz1+UL5DmxEPJq7RzJCvEyuWzBsnYFdMQmVcmIadRFElUot
	 cDWNYiMScPfVAxfuiccQmIZltvWVV8ZjPB5UT5Ux3+7wLbApNPOT8kg5t6p+MOduZYAD/
	 EasOgj3vMGWkBkQVDI+viSbV66P+LN0OcXeeDIVaS+ZnrwhgVDPC1U4refkFT9vcvvzyt
	 MnyKW0MGc3NoSsrzoPXyug1CGf/tqhh1iQlGpaxLqF0VJQbIiKCCJ+JesKUX7XhhiMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="F0L7syy/";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A91F606A31D;
	Thu, 17 Dec 2026 08:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A91F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F0L7syy/
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH80AGP262975;
	Thu, 17 Dec 2026 08:17:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=bw8Ruo
	9O7HI5SuX3TbCFQDe761n3EgbMMl8TOaS22ss=; b=F0L7syy/OtapUeASIwBx8r
	ACYWqqlBHpv1yyt3awN9/84YqXx+YpTwilbXHm+6byMvxq51ubupm0ZWy0sJKu/M
	MKoXGSWDQSKQYeCJSRaJZD1BPEF2vWJHbJoVCD+1N3PTrLuXVbPOffOuDXjksrPG
	kcjZWjgMVxWq+N+SKqQam8Dhe4bJc3Eje92YQXnSlo3GFGZmY4RCX+6FUKOeXQj/
	6YYlGa9QvVXio6KkKPbsvhS9spCh8MHUNKxzxVdQZzCjTEJY8dBPTVSacLUQVu4N
	RX4OpjKRK3Q4/dp154FdM7B5ZNzk1LErGO882BGPv9XxO2f1ieeYRXVQnElkX0lg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemt5ey-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 08:17:19 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7nKuo2617463;
	Thu, 17 Dec 2026 08:17:18 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k395ad-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 08:17:18 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BH8HG0229098274
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 08:17:17 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DE02D5805F;
	Thu, 17 Dec 2026 08:17:16 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 70F095805B;
	Thu, 17 Dec 2026 08:17:14 +0000 (GMT)
Received: from [9.111.33.123] (unknown [9.111.33.123])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 08:17:14 +0000 (GMT)
Message-ID: <f1a4bce0-8065-4fb8-b1dc-599462ceb585@linux.ibm.com>
Date: Thu, 17 Dec 2026 09:17:13 +0100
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
From: Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: Re: [PATCH v3 0/7] s390/vfio-ap: Fixes for queue reset and AQIC
 handling
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <762892c1-48d2-47f9-a0f9-2bf7fc36347b@linux.ibm.com>
 <0fa48041-a151-4840-9181-47a82124e0c2@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <0fa48041-a151-4840-9181-47a82124e0c2@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMSBTYWx0ZWRfX4nvm2bHsh+2e
 VWc68raxV53hUaaJQ7TkjhHne8uo8qH4tOX7C6pVjMjnsSQaYoFHnI6ZWLa8/FdLITSoP5iHm9w
 fwFP0k4BBYvmhZDYhGoEZqs4870xPaw=
X-Proofpoint-GUID: qil_5UzPTosRCbTcGC_G9FfyuQREtIeF
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b239a8f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=h6VAtI0b6u3ej9aYqgsA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: qil_5UzPTosRCbTcGC_G9FfyuQREtIeF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMSBTYWx0ZWRfXyqtzosmvBQaQ
 PpEgpVI9zqejrrFXDA4mWdzQ9bQH5Hv6S8JzqSCed929Al3O68K+mKj+ddDTvmBQf81ztFjg4S5
 853fRMeLjFxspIyG0nJuCYqnXlEnSGWloUGDfZ7n+2K0AUy6iRXvdW6FxO6LptIaSgjAbpPojI5
 Rjb84dWGQnSVyrrDPK+xSotG7EKbYgJiDC6Ef1utSyMR0C6sAg8tsb+eEXvFNt5juHONH3IhCcN
 JLfWORH7E6qgQN5DcO1xsqbnM7uZJp5ZtaRZ3fEIeWfbfa7RVq1zYmFfOpTumeVN7GX+ZHrLJCL
 uSrmSPmEVxaHJBls9LC2H3vKRK62oGKPoZZQ8tGtbzkAXp0HmOqs0/Wjo5aPqwauKfxVMFL6CjC
 mqjWS4DGUQVKoTMoULawWmb5d72WMRwmKg5KtaRg5/69bRqt39hUW8ft6L0xISdkA/ugqqDByaf
 8Xlmz3AOm8JzG42nKPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170031

Am 15.12.26 um 15:13 schrieb Jason J. Herne:
> 
> 
> On 12/15/26 5:27 AM, Christian Borntraeger wrote:
>> Am 11.12.26 um 19:39 schrieb Jason J. Herne:
>>> This is a bugfix series to address problems found during ai lead code review.
>>> Its focus is primarily reset & data security related.
>>>
>>> Summary of patches:
>>> - Patch 1: Prevent passing unreset, checkstopped, or deconfigured queues
>>>    through to guests so we don't risk leaking sensitive leftover data.
>>> - Patch 2: Re-filter queues when a guest is attached to avoid passing unreset
>>>    queues.
>>> - Patch 3: Bound the queue reset verification loop (2s timeout) to avoid
>>>    infinite hangs if resets fail to complete (rare or impossible).
>>> - Patch 4: Hold a private page reference on unconfirmed resets to satisfy
>>>    VFIO DMA unmapping while preventing page reuse/corruption by hardware.
>>> - Patch 5: Reject guest requests to mess with interrupts for queues the guest
>>>    does not own.
>>> - Patch 6: Clear dangling matrix_mdev references and clean up AQIC resources
>>>    for filtered queues during adapter/domain unassignment.
>>> - Patch 7: Fix resource handling and state tracking for rejected or
>>>    non-NORMAL AQIC enable requests.
>>>
>>> Changelog:
>>> v3:
>>> - Patch 2: Changed Fixes tags to be more accurate
>>> - Patch 3: Refactored apq_reset_check() loop order:
>>>      - Check for successful reset completion immediately after TAPQ.
>>>      - Check for timeout before re-issuing a ZAPQ on -EAGAIN or deferred resets.
>>> - Patch 4:
>>>      - Fixed missing parameter to vfio_ap_irq_disable() in
>>>        vfio_ap_irq_enable
>>>      - vfio_ap_irq_disable() updated to leak nib on unconfirmed reset, this
>>>        needed vfio_ap_wait_for_irqclear() to return status.
>>>      - A new Fixes tag added to cover new work
>>> v2:
>>> - Added two new patches. #2, #5
>>> - Patch 1: Changed Fixes tags to be more accurate
>>> - Patch 4 (v1's #3): Stopped NIB page leaking in a guest initiated path to avoid
>>>    potential adversarial guest from causing host memory leaks
>>>
>>>
>>> Jason J. Herne (7):
>>>    s390/vfio-ap: Prevent passing unreset queues
>>>    s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
>>>    s390/vfio-ap: bound the wait for queue reset verification
>>>    s390/vfio-ap: Hold a private NIB page reference when a reset is
>>>      unconfirmed
>>>    s390/vfio-ap: Reject PQAP(AQIC) for queues filtered from the guest's
>>>      APCB
>>>    s390/vfio-ap: clear matrix_mdev link for queues not reset on unassign
>>>    s390/vfio-ap: Fix resource handling for rejected AQIC enable requests
>>>
>>>   drivers/s390/crypto/vfio_ap_ops.c     | 268 ++++++++++++++++++++------
>>>   drivers/s390/crypto/vfio_ap_private.h |   2 +
>>>   2 files changed, 206 insertions(+), 64 deletions(-)
>>>
>>
>>
>> Jason,
>>
>> 1,2,5 and 6 seems ok, 3 and 4 need work and 7 depends on 4. Would it
>> make sense to pick only those 4 for now?
> 
> I think this would be an okay thing to do.
> 
> 3, 4 and 7 are pretty close to being ready, but splitting them out into a new followup series would be fine.
> I'm okay with it either way, just let me know what you decide and I'll adjust accordingly.

Lets respin the series. Its so close now to the 7.4 release, we have to run those as fixes anyway.

