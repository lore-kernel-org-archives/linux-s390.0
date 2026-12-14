Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245799;
	b=1T8xCfn0TEWTECA9796ubrgPflXiuQ762hBuJB1HyZOIGMPUg2XsfNEIfBftKSrw2xq5
	 IbIEuodm/u/pXS1zxcxerQxj7+UZNUyJuqia8eUBiWzTExNKm1LM3ap+zhTeeucKcvLpv
	 cbzlTpR06zkmqi5keuyjZi+wn+E91GtzlZ5tyPIGDUp2f9uXWXyxWHl+Bq25o8N5a4d3t
	 or8T1wr9fcOCumrLV+Wo3Ws0Oxk8ho/4k1b5XpX52It440nm9sTM4l2XZbcwhJBwWXVtS
	 3qayPvHBXg/9sX84sN4AfAZYyS0mUXy6arFapAshG0AZl8T28kZ4XHIF9y+oLPRPNCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TeGQ0F85OI7KEeN5rqpVN1/mHknzpNx8qGehpeYvMKg=;
	b=K8h6hdU3p+iCB+rTf5851Bv34YXgA9QEkoEQh20uT4TmBBAp7s13e5+PIgnJBYpzlp3x
	 Ab6RlWvK1iV5uoYr/tdv/53RYw2QHeJIgC8PuT66+QS1wp1g8I614xAMG2qOflIlt3J+6
	 I0YeBflG2QQoDqyousf2YYV3+HI8qgTfbb73+ZixhDm6q1pkD/rr6ZTcwFAAUSZnUG76m
	 7ftZu7ID+fUZnoUhTvy9Uy07CbXcnIZjaLdxnECbQRuh4qsrj29ncVcMDPY9j0cCE0Q+Y
	 l8Qu5xL4c2xRcykeGbcw5RGIydaTJDYyB0pznRJ0Vl9rKn2ptaTJzDJnK5xTdGi12lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkMIUg1b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306C8606A31D
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 10:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkMIUg1b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA1521F00936;
	Mon, 14 Dec 2026 10:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245798;
	bh=TeGQ0F85OI7KEeN5rqpVN1/mHknzpNx8qGehpeYvMKg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HkMIUg1bWFQv51ukSrtixOIIsu+ENrVveQ/YPgPa56hD5pyVoDmImB0O3MVr2Cku+
	 wGTMnZjnkf8McLNngBzk3YyYG65zXjoy+hhKeCx0FPP4BbI3/OLgl/l+hmeQ0VeNyp
	 mhFPbdiT/elTrl3H828eXI6dKCn0xMM19MY3GVG/E6tbDHC30fXAnhT4LssvkSe6+e
	 Gc/gD8mtcCgCKJJsbPrecewgDWg/PiTBt3kMIJxSMujPu/unlSUCIKBIBAGpkBrsd3
	 EelKbsBeSTJRf/pVvvb85kJtrZYm+dHnpe3t/kkT9VAGWDGOHPmdIZ8y/t64kwnU50
	 GZexEie5Li31Q==
Message-ID: <sashiko-outbox-268351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] cpu/hotplug: Reject hotplug state changes for
 non-hotpluggable CPUs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mete Durlu" <meted@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214-fix_target_state_hotpluggable-v2-1-df7e4dad4472@linux.ibm.com>
References: <20261214-fix_target_state_hotpluggable-v2-1-df7e4dad4472@linux.ibm.com>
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
Date: Mon, 14 Dec 2026 10:56:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cpu/hotplug: target_store() blocks bringup/no-ops on
  dev_offline_disabled()
--

commit 41207535f3f4d3fbec13719d9742373b5c287de5
Author: Mete Durlu <meted@linux.ibm.com>

cpu/hotplug: Reject hotplug state changes for non-hotpluggable CPUs

This commit rejects writes to the per-CPU hotplug/target sysfs attribute
with -EPERM when dev_offline_disabled() is true for the CPU device.

> diff --git a/kernel/cpu.c b/kernel/cpu.c
> index b3c8553d7bd6c..fdc5273668c6e 100644
> --- a/kernel/cpu.c
> +++ b/kernel/cpu.c
> @@ -2754,6 +2754,10 @@ static ssize_t target_store(struct device *dev, st=
ruct device_attribute *attr,
>  	ret =3D lock_device_hotplug_sysfs();
>  	if (ret)
>  		return ret;
> +	if (dev_offline_disabled(dev)) {
> +		unlock_device_hotplug();
> +		return -EPERM;
> +	}
> =20
>  	mutex_lock(&cpuhp_state_mutex);
>  	sp =3D cpuhp_get_step(target);

[Severity: Medium]
Can this unconditional dev_offline_disabled() check block bringing a
hotpluggable CPU back online via hotplug/target?

On arm64 with allow_mismatched_32bit_el0, enable_mismatched_32bit_el0()
runs at CPUHP_AP_ONLINE_DYN with no teardown callback and calls
dev_set_offline_disabled() on a hotpluggable secondary CPU mid-bringup.
If a later startup callback fails and rolls the CPU back to CPUHP_OFFLINE,
the flag stays set and subsequent writes to bring the CPU up fail with
-EPERM.

This also turns st->state =3D=3D target no-op writes from commit 64ea6e44f8=
5b
("cpu/hotplug: Make target_store() a nop when target =3D=3D state") into
-EPERM on non-hotpluggable CPUs, whereas device_online() does not check
dev_offline_disabled().  Limiting the check to downward transitions
(st->state > target) would prevent offlining without breaking bringup or
no-op writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-fix_target=
_state_hotpluggable-v2-1-df7e4dad4472@linux.ibm.com?part=3D1
