Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302149;
	b=Z+IsYtqYJ1YKUMnuhtjLwmr3cvCXi4WZF6OolYTtaKdJM1sKOD6EedyJnogSQK3UCD0k
	 d58eEw4Vut4byMZ3qoS3LWtz+0RmnZ5qHscFh0jIhzDxFgreVnzz/WC5STTzb32xUvJKA
	 T6x9nKLunmpgu8kIlv4lxP0jVc7ZJNQrNBUdaemUeqblu9FxQYupgqIG4+q6ca7v9g6e+
	 g3QKu/TRgNq06hBvzxqNkg2/Y53xcIPb/GBsDkwCF2WBzkt0wHvfMuuJO7XeklMWDBujc
	 UVPkXlDTr/PaYRTq0BKvYnCOREPa+ny2UXhprxvXbdfxPvUe4Q2axNA4JN5a0nlnc9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302149;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8cBoOgI/iAwZDGpE1QOgPX9I395/jSIsRsFhklc+p3E=;
	b=ExKkmhfVG+E8fhmgGmnLoavWlzpWYOSVsgGurv3CfvibDsw4F1/4fmh0AsjlKiDlwUEG
	 FocRB3+2gPZGrrtR5qOtQU4My4EUZNxqgaSc3Ct4BjHF2+vX2vGmkRSxdKgMMu2cUTQs9
	 7QZEbNaPpXgp+ZG224mtYYh0B8MO3O3CQ+T31M21mnKlWnX+laRQ/Dv/J1K5Msz9OkH90
	 AVynFwPcbYStelYhZ9puxuwoOizyVLJ8mxXgkKWweDhOvFLyvXTcy1ZJ8V9QV9rw11Kl9
	 gqRj8LOMd9MxyxFIaNFGWvxMvCWNUWy+/DMhPnPw/acRtei2piXxNu8wtAXkL2rNMyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYgx+jGQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116B4606A31D
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 02:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYgx+jGQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 521251F00936;
	Tue, 15 Dec 2026 02:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302148;
	bh=8cBoOgI/iAwZDGpE1QOgPX9I395/jSIsRsFhklc+p3E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nYgx+jGQatODzY3Bw71zcQN177fsTLXwboNuUSSYtEaqp4x5asGnldqz1cSfS0pSx
	 j1obUzcUUvycGL2oDEtMHKusR8q7tcZtd6o2hWeEgQ0Fy4UeYo//0na5GiZ15Vwa1h
	 YczPYZ6YQWciJvSfMNHiRLZxjigOHb/kqDyICAmt+QY0pQxpx8v39f1v0bxSLJHRvD
	 4ax3pTH0/YOMSncHKI3xNasSlpjSE3H/AIQrHwd0LJlXpJrj35PT9kH+LNk3xry7LN
	 4sNZIDxiMe4buVW864khbIVTENCgdT4D7VaTJlnqnHePKKMEa2MIOa0zncw8RGOJ2P
	 Mu7GWgJE6nEeA==
Message-ID: <sashiko-outbox-269835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] cpumask: add reset_preferred_cpumask() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yury Norov" <ynorov@nvidia.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261215022449.1757605-2-ynorov@nvidia.com>
References: <20261215022449.1757605-1-ynorov@nvidia.com>
 <20261215022449.1757605-2-ynorov@nvidia.com>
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
Date: Tue, 15 Dec 2026 02:35:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cpumask: non-atomic cpumask_copy() data race in
  reset_preferred_cpumask()
--

commit 82cf9b3d52f6f6666de212d938c1dd0446473336
Author: Yury Norov <ynorov@nvidia.com>

cpumask: add reset_preferred_cpumask() helper

This commit moves the steal governor's preferred CPU reset helper into
cpumask.h as reset_preferred_cpumask(), replacing the per-CPU
set_cpu_preferred() loop with a cpumask_copy() from cpu_active_mask.

> diff --git a/include/linux/cpumask.h b/include/linux/cpumask.h
> index bf89bb3f30f66..b13d099474bce 100644
> --- a/include/linux/cpumask.h
> +++ b/include/linux/cpumask.h
> @@ -1195,6 +1195,19 @@ void init_cpu_possible(const struct cpumask *src);
>  #define set_cpu_preferred(cpu, preferred) do { } while (0)
>  #endif
> =20
> +/**
> + * reset_preferred_cpumask - reset preferred CPUs to the active mask.
> + *
> + * Callers must serialize against CPU hotplug and other preferred cpumask
> + * writers.
> + */
> +static inline void reset_preferred_cpumask(void)
> +{
> +#ifdef CONFIG_PREFERRED_CPU
> +	cpumask_copy(&__cpu_preferred_mask, cpu_active_mask);
> +#endif
> +}

[Severity: Low]
Can cpumask_copy() on __cpu_preferred_mask cause a KCSAN data race against
concurrent readers?

Previously, restore_preferred_to_active() updated __cpu_preferred_mask using
atomic set_cpu_preferred() bitops.  With NR_CPUS > BITS_PER_LONG,
cpumask_copy() calls bitmap_copy() -> memcpy(), which performs unmarked,
non-atomic writes instrumented via __tsan_memcpy().

Meanwhile, scheduler and sysfs readers inspect cpu_preferred_mask locklessly
without cpus_read_lock():

CPU0                                CPU1
steal_governor_exit()               sched_balance_rq()
  reset_preferred_cpumask()           cpumask_and(..., cpu_preferred_mask)
    cpumask_copy(...)                   __bitmap_and()  <-- data race

Under CONFIG_KCSAN=3Dy, this triggers data-race reports even when
CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC=3Dy, because the memcpy() access
exceeds sizeof(long).  Using atomic bitops or per-word WRITE_ONCE() stores
would preserve word atomicity and avoid the KCSAN reports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215022449.1757=
605-1-ynorov@nvidia.com?part=3D1
