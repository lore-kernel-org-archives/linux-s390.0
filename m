Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439575;
	b=rqdJUqESsxRjfJMXT9YZHZIzVJLw9zQDXi0ZcaSbtQIXDSk7ZD3M5IzbANGvGmfiKtIu
	 rUBGnhxLwwKq4bLyRSa/L97ndVElNTh/7vBb5Fas9AWmCeYKdM9AEEN0B1nXUie1l96gt
	 kvKZ++0r6H/3lUqzwauPKP58k0IB7OuRZ7J3KO4e4R5r9x/Cyhv1+jUhL5AhS/C55uSIu
	 sXV0bJuy8jYm2/7IrB/KQW+hVBIH4k7+UlA+oEtxLZioNzCSnsr4+T6yPFHALRUIyZECk
	 +HLOrOagyld72O9aJMM6qPR/BPH0Yg+5gONJ80ZZ/LhzCABfP4FnPfWmRT9Olu9sfrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439575;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1RCWttdtqJbObvDu+abWuGHojd0Q9upa+iFjEOw8Opk=;
	b=MN75+yhpKzS1RtQrmeYYd7zBl8crhFYmOCS5/V6ZOe1f0n1tAhTUJMtkse2h5/kvHTKx
	 pfMqwlbCk0Z9qYNSNj9BDyE0zqqtFzBTZ2+puJIHhRDK/d/BDnAeR57eFUg/ulCMbIhGJ
	 Q23hYE6vIcVZcpnKcjXhc+RwJ/xhXWtJoAQ9SN5kzAqwnYrauiQ2Nc9IM5yPfZOiO/qct
	 8mJuYfUcUPAXsoXKiTNCT0QeQAs9L7HMc55eTba2f0pnefcgM/xz67A3jZfVCPE39mmoh
	 DnltXc21GYZVpMGO0BBf3dP9KBeCaEWNmFCXVByb/zG8cEREThOlzVCAPCdLyFRoAiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9agwRXR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233DE606A31D
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9agwRXR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8C5C1F00936;
	Wed, 16 Dec 2026 16:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439574;
	bh=1RCWttdtqJbObvDu+abWuGHojd0Q9upa+iFjEOw8Opk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K9agwRXRUC7MOfO0HYzcQDQs4nadW2tVEo40/AjyGTHd9aQoKhDniV3HfBeBT+TOl
	 CjQp9e4aem/sTeBhNMItGDeR9QOIqyUYbXZRf8dAdAePfqowy/5bf/AuVJFPP+Fj+r
	 3NtZg18U8Hc0nfPMNNFMq+GA5U+M85CHVrR0M0TEAeSDSLTFWHBMvrBdaGrt/DhwIa
	 4g/pYMCTpuqOfDQaWtRy2wlB2ObP+qFHgAgJsEPV+ApbYccXnX9jccPROffNV7Zjbk
	 QtDb28VWlQjNW61LPY6+Owcz4Y3vnoxQSbBgzZdG1/GYkIB2FU8CN1nl2aOD3DVzSS
	 AmvmeFu5U6nvQ==
Message-ID: <sashiko-outbox-273519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/1] s390/ap: Fix warning about sending uevent in
 non-sleeping context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harald Freudenberger" <freude@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216163154.32437-2-freude@linux.ibm.com>
References: <20261216163154.32437-1-freude@linux.ibm.com>
 <20261216163154.32437-2-freude@linux.ibm.com>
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
Date: Wed, 16 Dec 2026 16:46:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] s390/ap: unflushed SE_ASSOC uevent work causes UAF on module
  unload
- [Medium] s390/ap: async SE_ASSOC uevent races with device_del() and
  kobject_del()
- [Medium] s390/ap: out-of-order and stale SE_ASSOC uevents on
  system_percpu_wq
--

commit 3289362934a5b7f174494b75bf2275499004a3ad
Author: Harald Freudenberger <freude@linux.ibm.com>

s390/ap: Fix warning about sending uevent in non-sleeping context

This commit defers sending the SE_ASSOC uevent from ap_sm_assoc_wait() to
a dynamically allocated work item scheduled onto system_percpu_wq so that
kobject_uevent_env() runs in process context.

> diff --git a/drivers/s390/crypto/ap_queue.c b/drivers/s390/crypto/ap_queu=
e.c
> index bc03b2101e397..f2c4cd26ec0a9 100644
> --- a/drivers/s390/crypto/ap_queue.c
> +++ b/drivers/s390/crypto/ap_queue.c

[ ... ]

> @@ -438,6 +439,41 @@ static enum ap_sm_wait ap_sm_setirq_wait(struct ap_q=
ueue *aq)
>  	}
>  }
> =20
> +struct ap_se_assoc_uevent_work {
> +	struct work_struct work;
> +	struct ap_device *ap_dev;
> +	struct ap_device *card_dev;
> +	unsigned int assoc_idx;
> +};
> +
> +static void ap_asynch_se_assoc_uevent_work_fn(struct work_struct *work)
> +{
> +	struct ap_se_assoc_uevent_work *w =3D
> +		container_of(work, struct ap_se_assoc_uevent_work, work);
> +
> +	ap_send_se_assoc_uevent(w->ap_dev, w->assoc_idx);
> +	put_device(&w->card_dev->device);
> +	put_device(&w->ap_dev->device);
> +	kfree(w);
> +}

[Severity: Medium]
Can ap_send_se_assoc_uevent() race with device_del() and kobject_del()
when a queue is removed?

Holding get_device() keeps the ap_queue and ap_card structures allocated,
but it does not stop ap_scan_domains() from calling device_unregister() ->
device_del(), and ap_queue_prepare_remove() does not flush pending uevent
work.

In device_del(), kobject_uevent(KOBJ_REMOVE) runs and __kobject_del()
clears kobj->parent while leaving dev->bus and kobj->kset set.  Because
dev_uevent_filter() still returns 1 when dev->bus is non-NULL, the worker
proceeds into kobject_get_path() without locking:

ap_scan_domains()                 kworker
device_unregister()
  device_del()
    kobject_uevent(KOBJ_REMOVE)
    kobject_del()
      __kobject_del()             ap_asynch_se_assoc_uevent_work_fn()
                                    ap_send_se_assoc_uevent()
                                      kobject_uevent_env()
                                        kobject_get_path()
        kobj->parent =3D NULL;              walk kobj->parent  <-- data race

If kobj->parent is cleared while kobject_get_path() walks the hierarchy,
userspace receives a spurious KOBJ_CHANGE (SE_ASSOC) uevent after
KOBJ_REMOVE with an empty DEVPATH=3D, or a truncated DEVPATH=3D/<qid> if
kobject_del() completed first.

Cancelling or flushing pending uevent work during queue removal (or
checking device_is_registered() with proper synchronization) would avoid
emitting uevents on a deleted kobject.

> +static void ap_queue_send_async_se_assoc_uevent(struct ap_queue *aq)
> +{
> +	struct ap_se_assoc_uevent_work *w;
> +
> +	/* if allocation fails, we drop an uevent which is acceptable */
> +	w =3D kmalloc_obj(*w, GFP_ATOMIC);
> +	if (!w)
> +		return;
> +	INIT_WORK(&w->work, ap_asynch_se_assoc_uevent_work_fn);
> +	w->ap_dev =3D &aq->ap_dev;
> +	w->card_dev =3D &aq->card->ap_dev;
> +	get_device(&w->ap_dev->device);
> +	get_device(&w->card_dev->device);
> +	w->assoc_idx =3D aq->assoc_idx;
> +	schedule_work(&w->work);
> +}

[Severity: Medium]
Does unloading ap.ko while this work item is pending or running cause a
use-after-free of module text and data?

CONFIG_AP is tristate, so ap can be built as a loadable module.  Neither
get_device() nor schedule_work() pins THIS_MODULE, and because each work
item is dynamically allocated and untracked, ap_async_exit() and
ap_module_exit() do not drain pending work before unregistering
ap_root_device and ap_bus_type and unloading ap.ko:

rmmod ap                          kworker
ap_module_exit()
  ap_async_exit()
  root_device_unregister(...)
  bus_unregister(&ap_bus_type)
free_module(ap)
                                  ap_asynch_se_assoc_uevent_work_fn()
                                    <-- executes unmapped module text

When the worker runs ap_send_se_assoc_uevent() and put_device(),
ap_bus_type and ap_root_device are already unregistered and ap.ko text
and release callbacks may already be unmapped, causing a kernel oops or
panic.

Queueing this work on a dedicated workqueue destroyed in ap_async_exit()
before unregistering ap_root_device and ap_bus_type would ensure pending
work completes before module unload.

[Severity: Medium]
Could scheduling independent work items onto system_percpu_wq deliver
stale or out-of-order SE_ASSOC uevents?

Each association completion allocates a separate work_struct with a
snapshotted assoc_idx and schedules it without per-queue serialization,
and ap_asynch_se_assoc_uevent_work_fn() does not check current queue
state before emitting the uevent.

Because se_bind_store() unbinds via _ap_queue_init_state() without
cancelling pending work and emits SE_BIND=3D1 synchronously on rebind, an
earlier delayed work item can overtake SE_BIND=3D1:

CPU0                              kworker
ap_sm_assoc_wait()
  schedule_work(w1, assoc_idx=3DA)
se_bind_store(0)  /* unbind */
se_bind_store(1)  /* rebind */
  ap_send_se_bind_uevent()
                                  ap_asynch_se_assoc_uevent_work_fn(w1)
                                    ap_send_se_assoc_uevent(..., A)
                                      <-- stale SE_ASSOC after SE_BIND=3D1

Userspace then observes SE_BIND=3D1 followed by a stale SE_ASSOC=3DA on an
unassociated queue (and similarly, two associations on different CPUs
can be delivered out of order), corrupting its tracking of active SE
associations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216163154.3243=
7-1-freude@linux.ibm.com?part=3D1
