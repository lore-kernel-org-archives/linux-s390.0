Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302323;
	b=tFUqvNsE1VAAmWI1bq/jJvdQxXNs9T8d+Smb4fY59LtZDQNrP7tb8lcOczSm0L2X0Ks5
	 22NTJtw4kmCI/wdU5FO1PSwfyCc/KVTtix+PeBywYoy5mEgVM3GwWeWhqgxGAHskOwWcJ
	 XllzISdV5JMudIpSH6sbuvMG2EZHiF51hxc6OTbUOOxyUNAzy3IwKJv3CXAaKGYZJ13LD
	 5de4G9sfixUi1XJKqmuz8gdxaq9armkCUo2lTk6b9MGAFgJLSBZNTiG9k0wd/1rx9VnRv
	 hGOsl6LrT8lzNIy2wBkhtCua65PRRtAKIL3q40ppn16g5OIfig+qxdgrW0ixzQHBd9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KNuHJmfkB5c1GLzIAAM5iq9dA0xDQF+0hg19jzxyVcA=;
	b=GvYU76YzW0TSmQ0qhaMYJEJYQQY0faGxvzV723RAu2VXoffG/D5TKu/MCOhqdiqzdeY6
	 SCMa+H9VLCwpKkbPB2KctiZ1ZbeMD7xODwsxMVdi+yNuSvhD7Jyy5xNic0a6gEMFoEiem
	 oH5b0DU+Urw9mG4KAYX+MfWgk4sr+gYcaAIAotUYdVdZZUBewyFWbwYusQSuu60i0piNn
	 PbhGimQpqnJiA0IWTUguenfk5R5jsEvBTu4QkM0l3LnnuNyaXtbiIRd3TvTCo1HVLCGKo
	 97GAO3gxZRaqGwMGkjhfcR3nQMIEY8VF4P52O+UE91WNWyBD2uIW444yOXYr7TjCDsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXVaZsA2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BF8606A31D
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 02:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXVaZsA2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3615C1F00936;
	Tue, 15 Dec 2026 02:38:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302322;
	bh=KNuHJmfkB5c1GLzIAAM5iq9dA0xDQF+0hg19jzxyVcA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IXVaZsA2psvuyNyeZ0qSGfE78FzRAo+GBuJdxZblWl1HrBHPcav6qnZEhbH6csOrI
	 SVMi+7ekwu48OpBPAbvHBAp3PViehMBo9PZE5cV2+waaBtQq1HKNLNIZslWiiYi8zF
	 Xbe6Ylt/SuRiAwZBTVVwQ2Exjfl0MfhSAKSzkyuGTb+PU/Wd+d2/Iaux1BYc62RzUL
	 epHQEYXmaGKX1rZGO3pYMs7JV+eiimQ8vWIPHVObwVvqe1RQbF57ZIKDn3Ua5VVjam
	 HDrzYYlMm0DvltujS/nyFUI24YNSNlrb8zN3jVe+2TMF/OtO+Z783mnUjPpHYNn/Ss
	 NV3bNEl1CKU/Q==
Message-ID: <sashiko-outbox-269837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] sched: restore preferred CPUs when hotplug
 removes the last one
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yury Norov" <ynorov@nvidia.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261215022449.1757605-3-ynorov@nvidia.com>
References: <20261215022449.1757605-1-ynorov@nvidia.com>
 <20261215022449.1757605-3-ynorov@nvidia.com>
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
Date: Tue, 15 Dec 2026 02:38:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched: non-atomic cpumask_copy() write to live
  __cpu_preferred_mask
--

commit a3c7f5e80dd96c0a5b63c3fe055e018cd7da8b8c
Author: Yury Norov <ynorov@nvidia.com>

sched: restore preferred CPUs when hotplug removes the last one

When offlining a CPU leaves cpu_preferred_mask empty, this commit resets
cpu_preferred_mask to cpu_active_mask in sched_cpu_deactivate() and logs a
notice.

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 4d6353082339c..f05246f7ad6e8 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -8815,6 +8815,14 @@ int sched_cpu_deactivate(unsigned int cpu)
> =20
>  	set_cpu_active(cpu, false);
> =20
> +#ifdef CONFIG_PREFERRED_CPU
> +	if (cpumask_empty(cpu_preferred_mask)) {
> +		reset_preferred_cpumask();
> +		pr_notice("sched: last preferred CPU%u offlined; make all active CPUs =
preferred\n",
> +			  cpu);
> +	}
> +#endif

[Severity: Low]
Does reset_preferred_cpumask() introduce a data race on __cpu_preferred_mas=
k?

reset_preferred_cpumask() calls cpumask_copy(), which performs an unmarked
plain store or memcpy() via bitmap_copy().  While sched_cpu_deactivate()
holds cpus_write_lock(), other CPUs still read __cpu_preferred_mask
locklessly, for example via cpu_preferred() in sched_tick().

Other runtime updates to global CPU masks (such as set_cpu_preferred() and
set_cpu_active()) use atomic bitops via assign_cpu().  A plain store or
memcpy() triggers a KCSAN data race and allows non-atomic byte-wise stores
on multi-word masks; updating the mask with atomic bitops would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215022449.1757=
605-1-ynorov@nvidia.com?part=3D2
