Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319880;
	b=fvrl4vdio6beWFG4/3x+/U+CfX/gFd/Fpi8kZ1RxsBE7riYK9TJpyI5e8wSM/YT2jB/T
	 LCCYHbLprFuu3l+R92Www56l+fo+Kwe7vYx6lBphSqngAPkZWkV093ROeBZ8Pf+uyGxJJ
	 DenUDx6AlsGbgXImfI5P4kQmInfZqgyp4/M3Ql0RX7QOir+DYvWjQXKJSdP+Rm1eQMd+s
	 GnG2DzpXhPvXaIP+SQzcOPRpd0eIm+xDkXTNBeW5GDPvsbobHISt3Isfyo+PxZqbJcrjI
	 lMFTpVbvBnaGnXqEgKoCwGj8sUTc/LorPrJLc/JWS0eunruVqm6fyaaXJ+8n401IiXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319880;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A3Zyg7mtxRTUJMKYICYeKnOckJYayqgc5aFtZEz2ciQ=;
	b=Qr/3hcDhaaf3n9bndaIdWO18nOgOhZxP57gBdDQNGZqWuN8J7wAUHOn9DRDtIT46hwJn
	 7xIc+PNIHvX2+7uKK4+TI+U+H0ZEeJUT4vQOOnuL1JRsKTOZttpcJWlj521+uV82JUk3k
	 CoLcDbZtuyfzxA98yYq8gZQDA8rrCTSqG4BxSBHmKgbOL3okog5Abrsg7OMDeRNtynVdt
	 JFy9ELwee3YqhPPyUkQaVVaBmjOjrJr0a3t0q+JDU4jqDA+xWjn/QavajAIDNkJliMFSs
	 5Rgw7WHh1HYnHlFQY9J8ZvC1BMx1CF7um8XREm49NVs2g9ofX7B81sAGa6A0HTnArUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=C93J4xF9;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C564D606A31F;
	Tue, 15 Dec 2026 07:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C564D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=C93J4xF9
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UTUI1816102;
	Tue, 15 Dec 2026 07:31:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=A3Zyg7
	mtxRTUJMKYICYeKnOckJYayqgc5aFtZEz2ciQ=; b=C93J4xF9g53IRfrT/Km3JB
	+YyGcTNXVfpIoHTRQf8AmLtpnsDRNLIdo/+L2LCvo576qTWPwVuqG5ntAPmlM/9R
	3bX7hajBkTPXa9ayz6bNClR3nuK6TWugCg+OowN7AAP89KtMCml6gKg30Ec/Hwet
	SF7xZtPQS068CRVvZy6t8RZJq8YUF6KD08chED/3EnXyBFQexEZP9NPTyPAlcUu5
	QHxc0+43hfvgVcsGBkR84KJj6Y6tq9Z3HGCBtagh0mzPHyA3iWVngGOz4mWr9umS
	wOIEElL0i6AHLwGNzX9TPReTxVFAZdTRC1G7rYR8E5axcLn4jths0IZ2C9q3UG5Q
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyeme3f6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:31:14 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3JIqA2976929;
	Tue, 15 Dec 2026 07:31:14 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h0bfh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:31:14 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF7VCvX55378186
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 07:31:12 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4228758056;
	Tue, 15 Dec 2026 07:31:12 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 18F5E5805A;
	Tue, 15 Dec 2026 07:31:09 +0000 (GMT)
Received: from [9.123.8.4] (unknown [9.123.8.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 07:31:08 +0000 (GMT)
Message-ID: <6028e788-86c5-497f-99de-69bd049d60f0@linux.ibm.com>
Date: Tue, 15 Dec 2026 13:01:07 +0530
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
Subject: Re: [PATCH v4] module: drain external refs before freeing a
 failed-init module
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: mcgrof@kernel.org, da.gomez@kernel.org, samitolvanen@google.com,
        atomlin@atomlin.com, linux-modules@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org,
        pasic@linux.ibm.com, wintera@linux.ibm.com
References: <20261207114202.3068-1-mjambigi@linux.ibm.com>
 <2e258f4c-adef-4f4d-bd85-75e6510dee0b@suse.com>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <2e258f4c-adef-4f4d-bd85-75e6510dee0b@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfX0QCUeSHx+PEi
 GcZQTbBbiZetjb/DmisrIeGtJfzzxd/P2yPat+7C2TkPX0TMrRcy0uM/PhTfjBqGlJw4gubxAk0
 NYoqcUAxlikElqVZ/CD5a0GFyFF7wbs=
X-Proofpoint-GUID: dzXHKpj9qSRnnoAuZ4Jouj7s8FypNun1
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b20ecc3 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=8LCFmEvcs-bvPL67ijoA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 1NpkALERdnJG3NeqZ5H5HLjPdCRdEo9M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfX5mlFH5eyaKps
 1Yv9gCZmo9UQJmzSZ+QpB+VluqlRKk7OBIKNOP62MzzEfrYrQxHM4/guT6pyKYfL3Rz/IOhpk2e
 oykRHv/ohwjcLHo+KowPPFJxBJHOBPoRDaretMfVCycx5Px1oRjKTTT9kcznLdsMwly9TSE4Jj7
 H9o3hnDovU4sbfkbdzbhTVtgTqgE426GcNiid3V/H/ZlN8+epMLgmPhqyqn0X+QjgT4qwH6boD2
 91JFb1oU22uUFIHaecFQ1/QxP9f44GSsG7kDPKO0dD79lS1/IejHSw04U4VAo/G12tIl+uI557n
 wX1OB78OaESvw9CcUkR84XPGIGP35duvHrrNDec5IdXvz5cAii2UCafwPGtb8t2Xn3r3nQxou7A
 keyxbsCq8wprb8A6MIS7mXQLMI+hd6uCHySeHLvV4hz2ng94D/K7jWYr+Uw3VoA7t2wczEH19m2
 sLacRBYZ6xYL7wnRYLA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150029

Hi Petr,

Thanks. Answers inline; v5 will be a three-patch series.

> The module loader code is generally organized to avoid forward
> declarations. A patch can be added to move the idempotent logic (struct
> idempotent, idem_hash, idem_lock, idempotent(), idempotent_complete(),
> idempotent_wait_for_completion()) earlier in the file, before
> do_init_module().

Agreed; patch 2 moves it.

> 
>>  /*
>>   * This is where the real work happens.
>>   *
>>   * Keep it uninlined to provide a reliable breakpoint target, e.g. for the gdb
>>   * helper command 'lx-symbols'.
>>   */
>> -static noinline int do_init_module(struct module *mod)
>> +static noinline int do_init_module(struct module *mod, struct idempotent *idem)
> 
> Since the idempotent instance is now propagated down to
> do_init_module(), I think it would be better to make it a regular member
> of the load_info struct, which is normally used to track temporary data
> that needs to be passed around while loading a module. However, this
> could be done later.

I will fold it in now; patch 2 carries the idempotent request in
load_info and drops the extra argument from load_module().

> 
>>  {
>>  	int ret = 0;
>>  	struct mod_initfree *freeinit;
>> @@ -3229,6 +3234,58 @@ static noinline int do_init_module(struct module *mod)
>>  	mod->state = MODULE_STATE_GOING;
>>  	synchronize_rcu();
>>  	module_put(mod);
>> +
>> +#ifdef CONFIG_MODULE_UNLOAD
>> +	/*
>> +	 * The state change refuses new references. Dropping the base
>> +	 * reference lets the count reach zero, so a getter that raced the
>> +	 * state change is either counted and waited for here, or finds
>> +	 * zero. Wait for the remaining references to go before the GOING
>> +	 * teardown, which assumes that no reference is held, as
>> +	 * try_stop_module() guarantees on the unload path. Until then
>> +	 * module_refcount() reports one less than the references held.
>> +	 *
>> +	 * module_put() can run under a raw spinlock with interrupts
>> +	 * disabled, so a regular wait queue cannot be used and the rare
>> +	 * failure path should not add a wake-up to that hot path. Poll the
>> +	 * count instead, and warn once if a reference is still held after
>> +	 * 10 seconds.
>> +	 *
>> +	 * dec_if_positive keeps the count from underflowing if a buggy
>> +	 * init dropped more references than it took; a count of zero then
>> +	 * stays zero and no getter can revive the module. The sleep below
>> +	 * is idle and freezable, so it neither contributes to the load
>> +	 * average nor blocks system suspend, and it polls once a second.
>> +	 */
>> +	if (atomic_dec_if_positive(&mod->refcnt) > 0) {
>> +		unsigned long start = jiffies;
>> +		unsigned long warn_at = start + msecs_to_jiffies(10 * 1000);
>> +		unsigned long delay = msecs_to_jiffies(1000);
>> +		bool warned = false;
>> +		int refs;
>> +
>> +		/*
>> +		 * Release idempotent loads before waiting, so a failed init
>> +		 * delays only the task that ran it.
>> +		 */
>> +		if (idem)
>> +			idempotent_complete(idem, ret);
>> +
>> +		while ((refs = atomic_read_acquire(&mod->refcnt)) > 0) {
>> +			if (!warned && time_after(jiffies, warn_at)) {
>> +				pr_warn("%s: init failed but %d reference(s) are still held after 10s\n",
>> +					mod->name, refs);
>> +				warned = true;
>> +			}
>> +			set_current_state(TASK_IDLE | TASK_FREEZABLE);
>> +			schedule_timeout(delay);
>> +			__set_current_state(TASK_RUNNING);
>> +		}
>> +		if (warned)
>> +			pr_info("%s: init failed, references drained after %lu s\n",
>> +				mod->name, (jiffies - start) / HZ);
>> +	}
>> +#endif
> 
> The new wait logic can be moved into a separate function, since
> do_init_module() is already quite long.

Yes; drain_module_refs().

> 
> The code shouldn't depend on CONFIG_MODULE_UNLOAD. Otherwise, the
> use-after-free would remain present in builds with
> CONFIG_MODULE_UNLOAD=n. Instead, a preparatory patch should be added to
> make minimal reference tracking available in this configuration as well.

Patch 1 does that: refcnt and the get/put operations are always
available, and in the !UNLOAD build ref_module() keeps only the state
checks. The drain is then unconditional.

> 
> As mentioned previously, I don't think polling for module::refcnt to
> drop to 0 is the best approach. The task can be made to sleep properly
> and be woken up by module_put() when the refcnt goes to 0. This was
> already implemented using a waitqueue in v2. However, the issue was that
> module_put() can be called in atomic context, where wake_up_all() is not
> allowed on PREEMPT_RT since the waitqueue lock can sleep. Instead of
> going back to polling, this can be addressed by scheduling a work item
> to make the wake_up_all() call. Alternatively, the approach in v1 with
> a per-module completion could be reconsidered, as the single-waiter
> complete() is ok in atomic context.

I will take your attached patch: wait_event_state(module_ref_wq),
woken from module_put() through a work item.

> 
> It would be good to add a comment explaining that this logic is a last
> resort to prevent things from going wrong. Ideally, when a failed init

Included in drain_module_refs().

> runs its unwind path and unregisters from a specific subsystem, that
> subsystem should ensure that the module is no longer referenced by any
> in-flight operations. It has more control over the situation and can,
> for instance, cancel these operations. The module loader cannot do
> anything smarter than wait.
> 
> The code properly signals waiters on idempotent finit_module() loads.
> However, it should also handle duplicate init_module() loads by waking
> up waiters on module_wq. I realize that Sashiko found some issues with
> this, but they should be worked out.

I plan a separate *module_dup_wq*, woken at GOING, and keep module_wq
for resolve_symbol_wait(). Waking module_wq there gives -ENOENT for a
symbol it found and bypasses the weak-symbol fallback. Does that match
your intent, or would you prefer resolve_symbol_wait() to treat GOING as
-EBUSY?

> 
>>  	blocking_notifier_call_chain(&module_notify_list,
>>  				     MODULE_STATE_GOING, mod);
>>  	klp_module_going(mod);
>> @@ -3450,7 +3507,7 @@ static int early_mod_check(struct load_info *info, int flags)
>>   * zero, and we rely on this for optional sections.
>>   */
>>  static int load_module(struct load_info *info, const char __user *uargs,
>> -		       int flags)
>> +		       int flags, struct idempotent *idem)
>>  {
>>  	struct module *mod;
>>  	bool module_allocated = false;
>> @@ -3610,7 +3667,7 @@ static int load_module(struct load_info *info, const char __user *uargs,
>>  	/* Done! */
>>  	trace_module_load(mod);
>>  
>> -	return do_init_module(mod);
>> +	return do_init_module(mod, idem);
>>  
>>   livepatch_cleanup:
>>  	if (is_livepatch_module(mod))
>> @@ -3687,7 +3744,7 @@ SYSCALL_DEFINE3(init_module, void __user *, umod,
>>  		return err;
>>  	}
>>  
>> -	return load_module(&info, uargs, 0);
>> +	return load_module(&info, uargs, 0, NULL);
>>  }
>>  
>>  struct idempotent {
>> @@ -3695,6 +3752,7 @@ struct idempotent {
>>  	struct hlist_node entry;
>>  	struct completion complete;
>>  	int ret;
>> +	bool completed;
> 
> idempotent_complete() also calls complete() on its own
> idempotent::complete instance. The function can therefore use
> completion_done(&u->complete) to detect whether it has already been
> called, instead of tracking this separately with idempotent::completed.

Agreed.
