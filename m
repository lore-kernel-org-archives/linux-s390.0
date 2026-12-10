Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912401;
	b=sGtMpE1Fvkl4r8nsylqv/8+mJamJT+i8ZT4yIUAfK0wTe1rHqyEerqS6bjA1BY67iXb9
	 ZMwVGv5qbdJUg++wMKOqzDzlk4fGT944Kufr+K4JAp67d0zQkXOuTeOefSv7bHsCLr6rU
	 JHlEyaItb1/k+7jeghEgG7pSjEsQNXGK2sVHfmqnJHPNkZjTKI3BMzSKSqyud7AJu/dHi
	 1SLSRyw28SCzOBk5Ccfyd4RRStlSOhu6sP3rTmzf9MaeOO/4FKUs9zAZ8rI48FJkHjt9I
	 8xCmVPqfqnLyahhNiTRXnYUTGq+PuyBYFGjrh4/a7VLfVPyvIHCkNyBABz05X4/hY/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LJMaoNHm8ySZ3Ji8jfq4UYBIMgqekshoe38s2zK9+Oc=;
	b=LOr1csWL2e3UJYKdQN9QAsFooaxiU+glOqPtGCnUfMB87283pNkbfi6/teqkRR2jYOES
	 lIMkHlzLfzfVy5dUNcu1Zm0G484AB+uGKJYcOppZJz/5HgcW14WWiMv1EhDqPkAxhAc+q
	 RRqPJXqdkZ9KPEoTASFCFml4CH5e2jrSuXkp13hmysNN4iiU4SoFL/LXeddY3Pl6G1NOG
	 UwcVtKHTdmqtXgsFwlgEd39Hm1cQ4rKrhi3dwNOpdKZXj6P0xvFt9KEds9gngbr9Lniby
	 fsUU2aqEvQibIfxLcZhn+5D/AD0psPAj/93vpUw4X14IdItIq5G1rnANpsILTya3rMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=T9bAwgSu;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8FB606A31A;
	Thu, 10 Dec 2026 14:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C8FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=T9bAwgSu
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACdKlj3494930;
	Thu, 10 Dec 2026 14:19:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=LJMaoN
	Hm8ySZ3Ji8jfq4UYBIMgqekshoe38s2zK9+Oc=; b=T9bAwgSuejWAWoDZvWc92q
	Xr9Dmj9uXLxWXfTBYv+52UtD5jruL5CkL7AyVDzVQthUWNsABUkeXAehnutSFAeu
	aaWyKssOSTN8b2ovBnS6S8HhgL76QWNPaUl04HixaRW9unO5kefWZ69fRUf8RN/A
	2eeb6miX7n8dZgrkEx3oHbteUAgL5+iFARBP6igabAz0ID/wwx1Jb3qtnBwQwv2a
	Aa2kC3/X+3KMWEM+tqELQfZh/rL0oZIs0oY5FG5mcpbRfVUuSZ3CEprQG/v3KF3u
	wtR/J8TU9MuZ8Q+W075o3ABNF9lGM7OtgK0d21O3GT8FJD/6XY+ULJUvzNXtWq4A
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qp1a0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 14:19:49 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACHRKl1052807;
	Thu, 10 Dec 2026 14:19:49 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6e3w0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 14:19:49 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAEJkas65405260
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 14:19:46 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7B1EF5806F;
	Thu, 10 Dec 2026 14:19:46 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A193358061;
	Thu, 10 Dec 2026 14:19:44 +0000 (GMT)
Received: from [9.111.20.90] (unknown [9.111.20.90])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 14:19:44 +0000 (GMT)
Message-ID: <650c62ba-e614-435c-b241-566d5057d6bf@linux.ibm.com>
Date: Thu, 10 Dec 2026 15:19:43 +0100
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
Subject: Re: [PATCH v2] s390/tape: cancel delayed work on device removal
To: Tristan Madani <tristmd@gmail.com>
Cc: Stefan Bader <shbader@de.ibm.com>, linux-s390@vger.kernel.org,
        stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>
References: <20261019225606.1864082-1-tristmd@gmail.com>
From: =?UTF-8?Q?Jan_H=C3=B6ppner?= <hoeppner@linux.ibm.com>
Content-Language: en-US, de-DE
In-Reply-To: <20261019225606.1864082-1-tristmd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: rxxoEiA63ISb-fTpb2Qjhggj1yZsFikc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX2B9Z2Ateef26
 /Kb5APRGMWVBQJboebHrsEeYXujbH9lr6vqWZu9nid0zstsxu6h7jaIDQN93a2wHON0gmqv/zap
 wwXHz35+vwygjYJTbymjf+t+6ksY9Bvy0jH+r1ivgGEUO0Z8vRtFkvl0d/1MwyQ9T+5TjldtLgx
 0U711EivTB7WAaFAzP0Jwdka9EiKIbzmsGAkcFVl9cDr3QXlrAXlwqRjpAnTCDA74lxoQKk9Hgb
 GVZpoSW6Tm9mP5vPoKD8D7J3tHH7zEuGbC2/iHURZalr2U6oMKQTDZ8MnXYzUWYbJsQqm9GA2f+
 OerML2CZnRJ/OdSMrsTq7a1Qc1x4yR70aneRfNCgq2KfM7kfM5SGXzeCZxYbTL/h5kU5hzGtjq1
 +v+h5M5cyffLfNKPMGPvRvqPJj9yNYzRpuh1MZyWxf9XBBJxdJUvzfNofkezW3tVGX2Bj4sPfZA
 yACDhNohezOVpAp93ng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX4S7Jv3z6r51C
 5V0lqgRtAJOaQtReavEbEx2Spa3epCqnlJbL8rnl0rqA9rxErw74R+8Qsc23ixe0GfXmP/20IAy
 Yur09sdFFBqZAZulNJov4NP/dWu5vi4=
X-Proofpoint-GUID: lHjffQ_Fo4CkucUGJzDZ6Q2bv9A7pKVd
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1ab506 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22
 a=J_-Nd1mkAAAA:8 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=47LmLzVJ0sJGbUc1TXEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=n8ForQn92ZFaZtFqRdMw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100055

On 20/10/2026 00:56, Tristan Madani wrote:
> From: Tristan Madani <tristan@talencesecurity.com>
> 
> tape_generic_remove() drops the device reference without cancelling
> the pending delayed work tape_dnr. If tape_delayed_next_request() is
> still scheduled or running when the struct is freed on the final
> reference drop, the work function dereferences freed memory.
> 
> The cancel cannot go in tape_put_device() because that function is
> called from atomic context (under get_ccwdev_lock with interrupts
> disabled) and from within the work function itself, both of which
> would deadlock or sleep in atomic context with cancel_delayed_work_sync().
> 
> Add cancel_delayed_work_sync() in tape_generic_remove() after
> dev_set_drvdata() clears the device pointer and before dropping the
> final reference. At this point the spinlock is not held and the device
> is no longer reachable for new operations.
> 
> Fixes: 4111796d89b8c ("[PATCH] s390: channel tape fixes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

Hi Tristan,

thanks for the patch and sorry for the delayed answer:
Reviewed-by: Jan Höppner <hoeppner@linux.ibm.com>

> ---
> Changes in v2:
> - Moved cancel from tape_put_device() to tape_generic_remove().
>   tape_put_device() is called from atomic context (under spinlock with
>   IRQs disabled) and from within tape_delayed_next_request() itself,
>   so cancel_delayed_work_sync() there would deadlock or sleep in atomic.
>   tape_generic_remove() runs in process context with no locks held.
>  drivers/s390/char/tape_core.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/s390/char/tape_core.c b/drivers/s390/char/tape_core.c
> index bd8e3deb11993..cb5db2cabd21a 100644
> --- a/drivers/s390/char/tape_core.c
> +++ b/drivers/s390/char/tape_core.c
> @@ -662,6 +662,7 @@ tape_generic_remove(struct ccw_device *cdev)
>  	if (device) {
>  		sysfs_remove_group(&cdev->dev.kobj, &tape_attr_group);
>  		dev_set_drvdata(&cdev->dev, NULL);
> +		cancel_delayed_work_sync(&device->tape_dnr);
>  		tape_put_device(device);
>  	}
>  }

