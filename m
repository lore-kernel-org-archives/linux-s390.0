Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262594;
	b=fKu/Y7DmhRejgQkfXi6YcucM8oFXnt21E5wTQhjjvQ49E+oNPW2v5QNP003WFzcJqNv6
	 35g9Vdhnuj5Kd12KjJpYj+IPVwwCI1wwQil79iVtENp+7DOj3bHdXYxgCN7lFJopcMS0V
	 bgJ+kWPRPyKJLG9M+pjYLg5AV3Cvd8dg94s/OaO4K5Iz6tBmw0guI624yRkx9Pf9dCQtS
	 ogo2poAlYh/JfTrhD2vIT7wmuCgV3GQxveoQneWKoe7uw7d6TQznQuOFIvxdXS+76Zzgp
	 1jilKgTVEmC2j1KHdEOygqU+mTax0GUV6wb6lzhf79CqeJtjW4PA+Kr1yb9U2a2Efig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PMfWgTdPv24qeZMgS/Z8On7FKNZWnKUQcqTxzRq6XJE=;
	b=4waTQSIEUvuUForMpe+sLiZjaVs40XZ7HPYXnzb7Jv1TW/Kd5wRq0agrJsQS7Ybp8l5C
	 Tq8PlOkGKz3OpuxkmOceAVnyKYjl6dHHqHDItnpXaKQ84Sio5MkBR+Ogl1ZW84smbwi+0
	 GfGsTHPulwPqrMx31HeMWq/RLTsmjVS/DREbGsIFgKdxSpa/WlcFYEH3KFG+UFeE4n3vS
	 ZagWHqL16AqsuffQBbtRouM6SiNpZoMZyM+5nuECnMUOTAUsht5hLH5OU5Zju5SQjfrxx
	 VbrEyF84xZ16HESIpPq3RmkVshZqnwGC/O3WYSwwCohsVVHNfDvTRSx6DFanqN2O97Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oq0+R0bc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06E5606A31D
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 15:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oq0+R0bc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01D131F01568;
	Mon, 14 Dec 2026 15:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262594;
	bh=PMfWgTdPv24qeZMgS/Z8On7FKNZWnKUQcqTxzRq6XJE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oq0+R0bcalPTMcnRUQ1tpTXJzB6RW1hT9BHplHn4J2/4KTYLRPKUR2l8lI3xqLmFl
	 vw0EiH8X07xOKGQFW7ZPa7sIyqvbsG8314p9zlSs6EeyTSIGuCubZ2irOzdZY0C3vW
	 J9Lod2x+5zNLay5KGoZHqPIWnnsijycvUqcabqJGwqmeEXNTJ+UC9lQ8Q3T/bJzezv
	 qK9m6YJTghCR1oowlkrfKyB974yQT5OOhYhG0bmsLfj802GITg1V3rE/HlSXS1I81W
	 BLmKJVd1kqGLc6N0/yjSq3Cp2yWRZ+xNFtm2RJOQDKYM4J8fH0XLc8jy903ZKMYy4j
	 m6MeseTVCvsmw==
Message-ID: <sashiko-outbox-268895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] s390/ap: Fix warning about sending uevent in
 non-sleeping context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harald Freudenberger" <freude@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214152558.13097-1-freude@linux.ibm.com>
References: <20261214152558.13097-1-freude@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 15:36:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] s390/ap: use-after-free of aq->card in
  ap_se_assoc_uevent_work_fn()
- [Medium] s390/ap: module unload UAF from unflushed
  ap_se_assoc_uevent_work items
- [Medium] s390/ap: stale or reordered SE_ASSOC uevents from untracked
  async work
--

commit eabd0057c54221a672e90232354194a5704dff3d
Author: Harald Freudenberger <freude@linux.ibm.com>

s390/ap: Fix warning about sending uevent in non-sleeping context

This commit moves the SE_ASSOC uevent emission out of ap_sm_assoc_wait()
into a dynamically allocated work item scheduled on system_percpu_wq, so
kobject_uevent_env() is no longer called from non-sleeping context.

> diff --git a/drivers/s390/crypto/ap_queue.c b/drivers/s390/crypto/ap_queu=
e.c
> index bc03b2101e397..78ee35241c359 100644
> --- a/drivers/s390/crypto/ap_queue.c
> +++ b/drivers/s390/crypto/ap_queue.c

[ ... ]

> @@ -438,6 +439,45 @@ static enum ap_sm_wait ap_sm_setirq_wait(struct ap_q=
ueue *aq)

[ ... ]

> +static void ap_se_assoc_uevent_work_fn(struct work_struct *work)
> +{
> +	struct ap_se_assoc_uevent_work *w =3D
> +		container_of(work, struct ap_se_assoc_uevent_work, work);
> +
> +	ap_send_se_assoc_uevent(w->ap_dev, w->assoc_idx);
> +	put_device(&w->ap_dev->device);
> +	kfree(w);
> +}

[Severity: High]
Can ap_se_assoc_uevent_work_fn() dereference a freed aq->card if the parent
AP adapter is removed before the worker runs?

ap_queue_send_async_se_assoc_uevent() pins only the child ap_queue device
and does not take a reference on aq->card, which ap_queue_create() stores as
a raw pointer relying on the driver-core parent reference.  Because neither
ap_queue_prepare_remove() nor ap_queue_remove() flushes this work item, an
adapter removal can drop the parent reference and free the ap_card before
ap_se_assoc_uevent_work_fn() invokes ap_uevent():

CPU0                            CPU1
ap_sm_assoc_wait()
  ... -> schedule_work(&w->work)
                                ap_scan_adapter()
                                  ap_scan_rm_card_dev_and_queue_devs()
                                    device_unregister(&aq->ap_dev.device)
                                      device_del() -> put_device(parent)
                                    device_unregister(&ac->ap_dev.device)
                                  put_device(&ac->ap_dev.device)
                                    ap_card_device_release() -> kfree(ac)
ap_se_assoc_uevent_work_fn()
  ap_send_se_assoc_uevent()
    kobject_uevent_env()
      ap_uevent()
        aq->card->hwinfo  <-- use-after-free

device_del() leaves dev->bus and kobj->kset populated, so kobject_uevent_en=
v()
still calls ap_uevent() and reads aq->card->hwinfo from the freed ap_card.
Even when only the queue device is removed while the card stays alive,
userspace receives a spurious SE_ASSOC KOBJ_CHANGE uevent after KOBJ_REMOVE
with a truncated DEVPATH.

> +
> +static void ap_queue_send_async_se_assoc_uevent(struct ap_queue *aq)
> +{
> +	struct ap_se_assoc_uevent_work *w;
> +
> +	w =3D kmalloc_obj(*w, GFP_ATOMIC);
> +	if (!w)
> +		return;
> +	INIT_WORK(&w->work, ap_se_assoc_uevent_work_fn);
> +	w->ap_dev =3D &aq->ap_dev;
> +	get_device(&w->ap_dev->device);
> +	w->assoc_idx =3D aq->assoc_idx;
> +	schedule_work(&w->work);
> +}

[Severity: Medium]
Can unloading the ap module while a work item is queued or running cause a
use-after-free?

CONFIG_AP is tristate, so ap.ko can be unloaded through ap_module_exit().
This schedules an untracked work item onto system_percpu_wq without pinning
THIS_MODULE, and ap_module_exit() unregisters ap_root_device and ap_bus_type
without flushing pending work, allowing the worker to access an unregisteri=
ng
bus or execute freed module text.

[Severity: Medium]
Can scheduling untracked work items on system_percpu_wq deliver stale or
out-of-order SE_ASSOC uevents?

Because ap_se_assoc_uevent_work_fn() unconditionally emits the snapshotted
assoc_idx without checking current queue state, an unbind and synchronous
rebind can overtake a pending work item:

CPU0                            CPU1
ap_sm_assoc_wait()
  schedule_work(&w1->work)
  (assoc_idx =3D 1)
                                se_bind_store(0) -> _ap_queue_init_state()
                                se_bind_store(1)
                                  ap_send_se_bind_uevent()  (SE_BIND=3D1)
ap_se_assoc_uevent_work_fn()
  ap_send_se_assoc_uevent(..., 1)  <-- stale SE_ASSOC=3D1 after SE_BIND=3D1

Two consecutive associations queued on different CPUs can also be emitted
out of order, and a GFP_ATOMIC allocation failure silently drops the uevent.
Embedding a work_struct in struct ap_queue, canceling it on unbind or
removal, and rechecking the association state under aq->lock would avoid
stale or reordered uevents and remove the GFP_ATOMIC failure path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214152558.1309=
7-1-freude@linux.ibm.com?part=3D1
