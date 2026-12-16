Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440855;
	b=eOlK95Y9woKBYuXOBuOtP9y9pVeIHNr20WUwIY0MTSMaZ0TGJk1YQltdCcAYI/WRKQG8
	 4MoZFKJ8uNQqgg/xAjDAxNUmFUGdk2X9O43nXQB4Q3EJuF9cJFdTM2YnlAsizr3hLiueM
	 B+5PpAS+qFX+3V7JQMyb/xq5VfL069LSa2kPpE21G5SxJENmAoCwFp0cUpRpZ17/TPnZa
	 s3uJZP5BxUErP2DAKXA6XCVDBSmyEvepvmWvSXuF4XxzE8w4Ub1ZFnuCSzDoI58iW6E3M
	 mh63fbz1s3QopingXNL8ZhUj/mDc1aWlppFPLqqLh4LW5JJhtcJc6bnkPani5GT39MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:MIME-Version:Date:From:To:Cc:
	 Subject:Reply-To:Mail-Reply-To:In-Reply-To:References:Message-ID:
	 X-Sender:Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kuRHCBPRraWjVncDj5SCM+52y9jLy6rXM2myUNSQwsQ=;
	b=hRMkcKbw2fpISWYzy31ProZxUcVEb0sH79W9ngPjIQ4zhdtbCchoHh3e4dfRDqaKirSU
	 9hzk3hXgtH9MFgu5Wt/P2ajCqQ44XzfbBdCmls3q9MqX2KdeKMpn6BELONHd/S1vn7Gl2
	 kfAsiq+YFZcOgvPx+S+F7XRbvqfesSfOQO4ow4D2O1xnZfIUn0R8IuLXsZ8YrmGUdUl7m
	 FMDLWMezEUWwuMG5svWcsusoWSLXM+ErOr/nc1ih2gHyphPfezWJQS0JepntInUbdi9nz
	 npsBiiRX/VnX513aTPWenXTQuiaAe2B8n4DT4gd5+kBTwrbKAAGIFi3b3ijGini3LiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ixG0YYVg;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56267606A321;
	Wed, 16 Dec 2026 17:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56267606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ixG0YYVg
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0MFk4107629;
	Wed, 16 Dec 2026 17:07:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=pp1;
	 bh=kuRHCBPRraWjVncDj5SCM+52y9jLy6rXM2myUNSQwsQ=; b=ixG0YYVgxKSx
	/o/u8yc7+kS7fZzyal3vClHt32mayEbPlcvRLYL3AWDUFoU8jfBI/V26w2MPu1XV
	w8D4awzCp/mjKCWkePBhjFWJ4FvjeTFfnFaVsEt8/bRRbmBgxR2BAx4bWZycXKPT
	NUDU47kB9UFJ3uY5t1eW+S78yIrHvg1LBsrp2WvM+pOtOIYs1gokt1Wh/nDCDEXn
	f4SS56PUAhAlaBseJLiHXJfFwUnlVfqOiLfFx5kesD7IUqPfU8BoxR24037Aj+JG
	ZtDMW5IiTfk+2jhLjIf6AupdbFHfZ3xANCw/FK3yOUbEB6r5nUGWc0cAX+c8CuRJ
	Ukd8oj2VEg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfweva2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 17:07:34 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnIrn1210152;
	Wed, 16 Dec 2026 17:07:33 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h76j8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 17:07:33 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGH7VIg21037764
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 17:07:32 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D1A6758064;
	Wed, 16 Dec 2026 17:07:31 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2F5E95805C;
	Wed, 16 Dec 2026 17:07:31 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 17:07:31 +0000 (GMT)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 18:07:30 +0100
From: Harald Freudenberger <freude@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily
 Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: Re: [PATCH v4 1/1] s390/ap: Fix warning about sending uevent in
 non-sleeping context
Reply-To: freude@linux.ibm.com
Mail-Reply-To: freude@linux.ibm.com
In-Reply-To: <sashiko-outbox-273519@kernel.org>
References: <20261216163154.32437-1-freude@linux.ibm.com>
 <20261216163154.32437-2-freude@linux.ibm.com>
 <sashiko-outbox-273519@kernel.org>
Message-ID: <58a47f8ef9bdabbd028f27b840d8924d@linux.ibm.com>
X-Sender: freude@linux.ibm.com
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b22c556 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=MKWKPmxjnK1SGrluRJwA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: 26ALCzpI-_-fSYG0bWXuHkRP8kxOLYXO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX+aFQRADG8qYs
 b452983Us+OlT2+Jaguly8fBvtoHi5whgbon9KHns7J7Lrkwsa8SMaAOcXrbbfSKf1T4MEokBji
 +yvHweSnFlInE4mALkPm4ofcgKbHnrg=
X-Proofpoint-GUID: 26ALCzpI-_-fSYG0bWXuHkRP8kxOLYXO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfXzRDwt2aqDRdc
 sB3J9u6q2Z05DAz+Lmsvusry5FepH8sEu6beW8ZquHIXHeAnRX+QvmcDQkGvpXc0FOrO7sxtBfj
 Cj5W5dLCDWz4P7Pedh+9ir6TagoyEvKPq/ecZVKygzeoIFO7cwv7N7aqanjsofWOonbFlKy/uD8
 PCTvIQIFeH91SAmtkf1tfvnw/CHSUAPg+e9ac5iq9jKOQ403X89aW+6npHQDietASAD4WVzi2CP
 2kbeZMRKAb9PV4oJEC1QUt+JtV7GK27v9+D/iowWVZT+UmqH9CcpkOgU077DMWAe4BBrZwwIET9
 /9xdpgfEaSj7yAaF5BcHe6F72mFZsuyFzT6Ll1CPYaBAM1MkY8Ad51gwZbTERWPPAMaVJ5dxmE7
 i2KZ3CwDIHycK41ZhVYaPIEB7BQsje2YEEIAL/eXrNvbLKtpAqgb1OmyrVdv42VBShZCW1v9U82
 uCcsPaTlTeDtlT5iFmw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160067

On 2026-12-16 17:46, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] s390/ap: unflushed SE_ASSOC uevent work causes UAF on module
>   unload
> - [Medium] s390/ap: async SE_ASSOC uevent races with device_del() and
>   kobject_del()
> - [Medium] s390/ap: out-of-order and stale SE_ASSOC uevents on
>   system_percpu_wq
> --
> 
> commit 3289362934a5b7f174494b75bf2275499004a3ad
> Author: Harald Freudenberger <freude@linux.ibm.com>
> 
> s390/ap: Fix warning about sending uevent in non-sleeping context
> 
> This commit defers sending the SE_ASSOC uevent from ap_sm_assoc_wait() 
> to
> a dynamically allocated work item scheduled onto system_percpu_wq so 
> that
> kobject_uevent_env() runs in process context.
> 
>> diff --git a/drivers/s390/crypto/ap_queue.c 
>> b/drivers/s390/crypto/ap_queue.c
>> index bc03b2101e397..f2c4cd26ec0a9 100644
>> --- a/drivers/s390/crypto/ap_queue.c
>> +++ b/drivers/s390/crypto/ap_queue.c
> 
> [ ... ]
> 
>> @@ -438,6 +439,41 @@ static enum ap_sm_wait ap_sm_setirq_wait(struct 
>> ap_queue *aq)
>>  	}
>>  }
>> 
>> +struct ap_se_assoc_uevent_work {
>> +	struct work_struct work;
>> +	struct ap_device *ap_dev;
>> +	struct ap_device *card_dev;
>> +	unsigned int assoc_idx;
>> +};
>> +
>> +static void ap_asynch_se_assoc_uevent_work_fn(struct work_struct 
>> *work)
>> +{
>> +	struct ap_se_assoc_uevent_work *w =
>> +		container_of(work, struct ap_se_assoc_uevent_work, work);
>> +
>> +	ap_send_se_assoc_uevent(w->ap_dev, w->assoc_idx);
>> +	put_device(&w->card_dev->device);
>> +	put_device(&w->ap_dev->device);
>> +	kfree(w);
>> +}
> 
> [Severity: Medium]
> Can ap_send_se_assoc_uevent() race with device_del() and kobject_del()
> when a queue is removed?
> 
> Holding get_device() keeps the ap_queue and ap_card structures 
> allocated,
> but it does not stop ap_scan_domains() from calling device_unregister() 
> ->
> device_del(), and ap_queue_prepare_remove() does not flush pending 
> uevent
> work.
> 
> In device_del(), kobject_uevent(KOBJ_REMOVE) runs and __kobject_del()
> clears kobj->parent while leaving dev->bus and kobj->kset set.  Because
> dev_uevent_filter() still returns 1 when dev->bus is non-NULL, the 
> worker
> proceeds into kobject_get_path() without locking:
> 
> ap_scan_domains()                 kworker
> device_unregister()
>   device_del()
>     kobject_uevent(KOBJ_REMOVE)
>     kobject_del()
>       __kobject_del()             ap_asynch_se_assoc_uevent_work_fn()
>                                     ap_send_se_assoc_uevent()
>                                       kobject_uevent_env()
>                                         kobject_get_path()
>         kobj->parent = NULL;              walk kobj->parent  <-- data 
> race
> 
> If kobj->parent is cleared while kobject_get_path() walks the 
> hierarchy,
> userspace receives a spurious KOBJ_CHANGE (SE_ASSOC) uevent after
> KOBJ_REMOVE with an empty DEVPATH=, or a truncated DEVPATH=/<qid> if
> kobject_del() completed first.
> 
> Cancelling or flushing pending uevent work during queue removal (or
> checking device_is_registered() with proper synchronization) would 
> avoid
> emitting uevents on a deleted kobject.
> 

This is possible but unlikely - an ap queue device is fading away while
an asynch uevent is pending. However, it does no harm other than sending
an weired uevent to user space.
-> no plan to fix this

>> +static void ap_queue_send_async_se_assoc_uevent(struct ap_queue *aq)
>> +{
>> +	struct ap_se_assoc_uevent_work *w;
>> +
>> +	/* if allocation fails, we drop an uevent which is acceptable */
>> +	w = kmalloc_obj(*w, GFP_ATOMIC);
>> +	if (!w)
>> +		return;
>> +	INIT_WORK(&w->work, ap_asynch_se_assoc_uevent_work_fn);
>> +	w->ap_dev = &aq->ap_dev;
>> +	w->card_dev = &aq->card->ap_dev;
>> +	get_device(&w->ap_dev->device);
>> +	get_device(&w->card_dev->device);
>> +	w->assoc_idx = aq->assoc_idx;
>> +	schedule_work(&w->work);
>> +}
> 
> [Severity: Medium]
> Does unloading ap.ko while this work item is pending or running cause a
> use-after-free of module text and data?
> 
> CONFIG_AP is tristate, so ap can be built as a loadable module.  
> Neither
> get_device() nor schedule_work() pins THIS_MODULE, and because each 
> work
> item is dynamically allocated and untracked, ap_async_exit() and
> ap_module_exit() do not drain pending work before unregistering
> ap_root_device and ap_bus_type and unloading ap.ko:
> 
> rmmod ap                          kworker
> ap_module_exit()
>   ap_async_exit()
>   root_device_unregister(...)
>   bus_unregister(&ap_bus_type)
> free_module(ap)
>                                   ap_asynch_se_assoc_uevent_work_fn()
>                                     <-- executes unmapped module text
> 
> When the worker runs ap_send_se_assoc_uevent() and put_device(),
> ap_bus_type and ap_root_device are already unregistered and ap.ko text
> and release callbacks may already be unmapped, causing a kernel oops or
> panic.
> 
> Queueing this work on a dedicated workqueue destroyed in 
> ap_async_exit()
> before unregistering ap_root_device and ap_bus_type would ensure 
> pending
> work completes before module unload.
> 

Acceptable risk - the AP bus as a kernel module is anyway only a 
playground
for developers - any real kernel build by distro partners uses the AP 
bus static
build into the kernel. If this is to be fixed, then I would choose to 
remove
the tristate for the AP bus code (which would also solve other problems 
around
this questionable feature).
-> no plan to fix this

> [Severity: Medium]
> Could scheduling independent work items onto system_percpu_wq deliver
> stale or out-of-order SE_ASSOC uevents?
> 
> Each association completion allocates a separate work_struct with a
> snapshotted assoc_idx and schedules it without per-queue serialization,
> and ap_asynch_se_assoc_uevent_work_fn() does not check current queue
> state before emitting the uevent.
> 
> Because se_bind_store() unbinds via _ap_queue_init_state() without
> cancelling pending work and emits SE_BIND=1 synchronously on rebind, an
> earlier delayed work item can overtake SE_BIND=1:
> 
> CPU0                              kworker
> ap_sm_assoc_wait()
>   schedule_work(w1, assoc_idx=A)
> se_bind_store(0)  /* unbind */
> se_bind_store(1)  /* rebind */
>   ap_send_se_bind_uevent()
>                                   ap_asynch_se_assoc_uevent_work_fn(w1)
>                                     ap_send_se_assoc_uevent(..., A)
>                                       <-- stale SE_ASSOC after 
> SE_BIND=1
> 
> Userspace then observes SE_BIND=1 followed by a stale SE_ASSOC=A on an
> unassociated queue (and similarly, two associations on different CPUs
> can be delivered out of order), corrupting its tracking of active SE
> associations.

Yes possible but very very very unlikely and user space must not relay 
on
uevents anyway. With asynch processing things like that can happen as is 
the
nature of asynchronous events. Acceptable and having a close look onto 
how
the kernel code and userspace processes and delivers uevents there is 
always
asynchronous processing with the risc that the userspace is informed 
about
a fact which is no longer true at that time.
-> no plan to fix this
