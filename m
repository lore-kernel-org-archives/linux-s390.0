Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242351;
	b=0HpDNn/QohGGr2nHzRsoR2zV4+ovJHo2ji0fZ4a5oOakklJiJZtnFPDADIrxvNaks/F4
	 uR0Fe5eXo/ZGML8S9msTerAWS8wlcihBXSp5tzU3pfT/mRYzsncM5/hRHrLU4x11dpkZ1
	 OZkMfvQn/cPCzcTBrRJK8SN0MgwFZbCTU+SSSNcgNVVEUbVzy653F/XzEcyhzilucX41i
	 9UeR5OKJMbTSKp+g/t/qQz7orqauYnmGqpm91y1XxZ+CRYf5qTTvfE0NUU8wNJWhcC7vP
	 GSZ0KFs43B32+q2BZ3++qCZp0AbFbd6A8EEK1sRc57vOpPRjKjjciCvJ72dQmb6x5nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242351;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NiJibJfXoIWVrS92+D/0X1XPfUQPy4yXAMhMI8B9fCk=;
	b=LYRVRN0O3VBcK+2dHc0z8Kbg5tre+MsdP6z/F84VCvCjKhD5K/T5UQISHMo6meLSL0M1
	 FxoNRZ5yzYnTA6iL8cdIZ6ZcHZk1SHRBQZW5U8Dw6ztCPDEqO+FGUClSTd4IHOpQPzyie
	 JnL/2xQPEig6uLC/qRiHL4zDwL5Psf8MuW6QpvWYvIXvqEZhq26B7Om1+9UzUhUh4b6y0
	 BhluO3L+oDECF3ioqPYUoqKsCfoYo+SNtQ7ga2XMtP2OoOxkPpSzHtndpggLYaymBjhav
	 wgShoJf7bI/wcox0elj2FiOKGZmeffwMiMyQl4dS4FEpzv8HATxmkhBKIE2YfzhAt/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTB6AYNf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A121E60A261D
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 09:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTB6AYNf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D4651F01803;
	Mon, 14 Dec 2026 09:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242351;
	bh=NiJibJfXoIWVrS92+D/0X1XPfUQPy4yXAMhMI8B9fCk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hTB6AYNf+ejDRvq2kve+0yztPyLerjJ/kR1j7ZZIStuAHODSz7VGIq6IBTSXn7p6X
	 HDJf+o0pa4P87tj4SbfJOIj1kg/mHl4fxi7sB2mMQdfOdJl2qNFJ9VjTERANqVC8G8
	 1AspbiQfjcqHDGeF5QLMHw+05BtT002P3ZpHTMn4+A4xFOZw9s/M7jm9DcMxaQvHly
	 1LIGgVZxcv19vIB3b6dyt3MBkM+v48odKk7J5IjSV7kX//Y5KbeS2dfK2sdxLDwUU4
	 QM/SO/xLv1FjyeBOgYdiBR0+AOM/pUgZdiFPE1bJEa2OWaCS9GplYnLU4SJqq/JJev
	 L6xvLiP2InkxQ==
Message-ID: <sashiko-outbox-268247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] cpu/hotplug: Reject hotplug state changes for
 non-hotpluggable CPUs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mete Durlu" <meted@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214-fix_target_state_hotpluggable-v1-1-486e9fd55899@linux.ibm.com>
References: <20261214-fix_target_state_hotpluggable-v1-1-486e9fd55899@linux.ibm.com>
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
Date: Mon, 14 Dec 2026 09:59:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cpu/hotplug: target_store() bypasses dev_offline_disabled()
  check
--

commit 8bce4c8ae3939e7af2f7b26dd12da39aabde9300
Author: Mete Durlu <meted@linux.ibm.com>

cpu/hotplug: Reject hotplug state changes for non-hotpluggable CPUs

This commit checks cpu->hotpluggable in target_store() and returns
-EINVAL for CPUs marked non-hotpluggable.

> diff --git a/kernel/cpu.c b/kernel/cpu.c
> index b3c8553d7bd6c..f03f027ee2a3e 100644
> --- a/kernel/cpu.c
> +++ b/kernel/cpu.c
> @@ -2736,9 +2736,12 @@ static ssize_t target_store(struct device *dev, st=
ruct device_attribute *attr,
>  			    const char *buf, size_t count)
>  {
>  	struct cpuhp_cpu_state *st =3D per_cpu_ptr(&cpuhp_state, dev->id);
> +	struct cpu *cpu_device =3D container_of(dev, struct cpu, dev);
>  	struct cpuhp_step *sp;
>  	int target, ret;
> =20
> +	if (!cpu_device->hotpluggable)
> +		return -EINVAL;
>  	ret =3D kstrtoint(buf, 10, &target);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Should this check dev_offline_disabled(dev) under
lock_device_hotplug_sysfs() instead of cpu_device->hotpluggable?

register_cpu() already initializes dev_offline_disabled(dev) from
!cpu->hotpluggable, and subsystems also call dev_set_offline_disabled()
at runtime without clearing cpu->hotpluggable.

On arm64 with allow_mismatched_32bit_el0, enable_mismatched_32bit_el0()
marks the chosen 32-bit-capable CPU that way.  Writing 0 to its
hotplug/target still offlines the last 32-bit-capable CPU, hitting BUG()
in select_fallback_rq() when a 32-bit compat task is scheduled.

Checking before lock_device_hotplug_sysfs() also races with a concurrent
dev_set_offline_disabled() under device_hotplug_lock, and device_offline()
returns -EPERM rather than -EINVAL when dev_offline_disabled(dev) is set.

Checking dev_offline_disabled(dev) after lock_device_hotplug_sysfs() and
returning -EPERM covers both boot-time and runtime offline-disabled CPUs
without needing container_of().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-fix_target=
_state_hotpluggable-v1-1-486e9fd55899@linux.ibm.com?part=3D1
