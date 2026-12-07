Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672090;
	b=riPNmI6TgLcEMbTwhRx69teahEbrBt1+PM6U0HgZB38Owrw5VAuCsNS/gkhq2Sj46XyJ
	 DHgKDTw1PC1Ut+VLHFzJ8I03ZTBg49rdjIJHJlG9WWfedTh06WZVKrc7wR1BIUR8+vjQo
	 iOqRmjxuTksoZYERAzSzcRcsSjORdQ9/cYu4lIkyW/o3PQ20xKlr11K3MOKqLYN0qO1ef
	 Fm+7DePZyAxh8OrHkxPA1WMosvyy2ekOevELQykqR++a6SnPWvs3y+3grwaKckErzN5zw
	 UJsGQ/T8GdbjyMujrXwudeyhnkNH6ecBicZXUFFmd1FBORB3CIIWDv186Kyro4vAPPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672090;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/SFWV/EtRetYWrNnpNEH7FnHanF0b3HWMkqbEX1G0pI=;
	b=O0eLddzbz/CJqP7wIb7+w7bAPO4STUCcnfh0ptS+5AroplpUa8vIoSJnjkRv513cgpyK
	 sB/83o5kHC5TsoIzy4wP572PcLpEIpQFrzHIvFqHl82Ccg1fNt383jELK9LlE95mw+3ik
	 hYLpPFbSZDh6h4HRnltJEmEWZVpWSo7rUlGcil9Nf59sWNZIWgvNJ3onAMdJ+rPUsmJ3h
	 DW1GM3fSUQb42P+vw+puhzkAsAxV/gLjdzPW6NoMnvJy9Al3GL8T6US4CkGmgr3mabh3e
	 +ga6RJa0FbNcwL7ax3se+Z042tFi5gQtBUgNsaTOCl9z3D/NkNopMxjMX2qmz7u4Nkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d97Jt8Pz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350FE606A31D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 19:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d97Jt8Pz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 646FD1F00936;
	Mon,  7 Dec 2026 19:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672090;
	bh=/SFWV/EtRetYWrNnpNEH7FnHanF0b3HWMkqbEX1G0pI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d97Jt8PzI374aA+MIVvbJczfjQrH0qZFvAveMk4yztJjwYG/vXNjWx+3hRuEtozLA
	 rmvkdCVq+S2X6iO+o0G0peuhK3IqeA1jkbXefidVGb6VFgMnW3PJ7DGnBGg3uy1kAi
	 jnNgZw2Nl0/wEASHQmh+RgdUE5hyDC5/OqVOE08JHfrWtsn1N8aZOrEJDKM3glPzBN
	 CXgkdMp2lPBBfHry4z0KP+bHhZjyYVi76314bFR/gcbVcLcUtvIlVQu58hsg6TPiJa
	 DjWuaxqNQ3i2Ni7ezL3FlMvq5qnLtZKns6v/+1ZxW46FJcPliD5kGuHcyFGEX05NeY
	 toBtgkLlWDsNQ==
Message-ID: <sashiko-outbox-254898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/8] s390/kexec: Pass crashkernel CMA ranges to the
 kdump kernel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikhail Zaslonko" <zaslonko@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
Cc: "Ilya Leoshkevich" <iii@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, "Jiri
 Bohac" <jbohac@suse.cz>, "Jonathan Corbet" <corbet@lwn.net>, "Usama Arif" <usama.arif@linux.dev>, linux-s390@vger.kernel.org, kexec@lists.infradead.org
In-Reply-To: <20261207175424.3406224-4-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
 <20261207175424.3406224-4-zaslonko@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:34:48 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/kexec: commit message cites deprecated
  kexec_crash_cma_ranges sysfs path
--

commit eeee3c24e40da9cf1561a3882a4aa086c1e49404
Author: Mikhail Zaslonko <zaslonko@linux.ibm.com>

s390/kexec: Pass crashkernel CMA ranges to the kdump kernel

This commit stores sorted crashkernel CMA ranges in the kdump kernel
parmarea during kexec_file_load().

> The kdump kernel expects the ranges in ascending order. The generic code
> does not guarantee that, as reused hugetlb CMA ranges are added before
> dedicated ones. Sort a copy of the ranges, so the order in
> /sys/kernel/kexec_crash_cma_ranges does not change.
>
> For kexec_load(), kexec-tools would have to fill in the ranges. It can
> read them from /sys/kernel/kexec_crash_cma_ranges and has to sort them.

[Severity: Low]
Should this reference /sys/kernel/kexec/crash_cma_ranges instead of
/sys/kernel/kexec_crash_cma_ranges?

Documentation/ABI/obsolete/sysfs-kernel-kexec-kdump marks
/sys/kernel/kexec_crash_cma_ranges obsolete (for removal after 2028),
and kernel/kexec_core.c only creates it as a compatibility symlink.
Pointing kexec-tools at the current path avoids relying on it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207175424.3406=
224-1-zaslonko@linux.ibm.com?part=3D3
