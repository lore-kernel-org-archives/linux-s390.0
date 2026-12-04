Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375941;
	b=GL8zWG3FeHJXhCTuCfL59ciYVHhCZ4cY3zLVMbtp1b5WzJ43j4BqfpoD7Mh7jE0gYhEV
	 uXjO4mqCRvypQgnn3BssPnpKTHhZ+2yuw0lkz2r3ALHaLGcqgREB5LuAfmt4Y24oUTshR
	 +Co6/OXNvpnQ6+EwCZYMafuTbYuV93OmIzOqTcW/KQwgVUAey9m7JgGbstEVDFz9dGcXv
	 oTkgwJeKuxnUPp/5jOiyil+esjbKmlJYJLq0sN5ZOG6ura8x0HpAwGQNZdjBelnN+nwkp
	 pLN8bpqt7QxLhcilYvLDU9PGnraklLpTRew3DfyvmufiM5+Ihud+x5btcSKMTVK+UZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4BApwrkg3rYHo6/hX4izbRzAR9JBSaQCXXuPIQw52us=;
	b=NTbLCWtW6nHPHKrv16E0n5Wx+IX+f9awakrYyzWwgZ+ks6CXYoB69RLDB3hxNZFarqAz
	 l8UxvQsbJPyoh/HRuylA/LkdzHePwjnXr/PB+mj+3haHqO17Iqcf+ARnM67GuZweuJ6zD
	 u6VPVith7tSUPbjbyCZk9nRouKko58/QKFrX1/vjVOohRPs5OVf3pLPoHiUkJq1dHdA3E
	 0dHqyQfy1i3JodL/3p41KJM3TbsQpJis5DGBNWkEbUolyhq4OqRNCKqcWf2ovaDfbQACP
	 NqnTkCMNhGCzN2NE+E4kRe1WmE2WiWIaFmkGpN9x5uwUKsuhYdEd2+/BTN7ermkkEGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g19ELyyy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B58606A322;
	Fri,  4 Dec 2026 09:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g19ELyyy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 781E81F000CE;
	Fri,  4 Dec 2026 09:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796375940;
	bh=4BApwrkg3rYHo6/hX4izbRzAR9JBSaQCXXuPIQw52us=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g19ELyyyrCKRVawquiHpddTNT8RN4bRRbkJGW0s34TJ0P0FBtMF1khaXeo8VN5eFt
	 HQfBPaScm9/6UlE/svb3gl1MVkkHnaQ07ai+1TScp+cAwmdJJKb5omy8JrK16uK5tW
	 Xda3ZoOQtf1Lks7ball/r3JmXeF35T2jXPWjMIhJgb2lqTSjpJhVSVq4j9PsXc17VL
	 58dCSpgv1St1H/N/bATj4XN+4w26IUtdOyr/hocng2DfHX+fXLcyH41zTHU6WfUOVB
	 VWMcJKNr44Ckfds6++3QnS21l/S2HjGSoQLIAThvyDjV8IglNsI3hfYI1QU/f4bBAv
	 I8nUrM1oZRvig==
Message-ID: <sashiko-outbox-249484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KVM: s390: arm64: Use a sequence number in the
 s390dbf name
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Borntraeger" <borntraeger@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>, linux-s390 <linux-s390@vger.kernel.org>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>
In-Reply-To: <20261204091131.150681-3-borntraeger@linux.ibm.com>
References: <20261204091131.150681-1-borntraeger@linux.ibm.com>
 <20261204091131.150681-3-borntraeger@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 09:19:00 +0000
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
- [Low] KVM: s390: arm64: missing Fixes trailer for kvm_arch_init_vm()
  dbf naming fix
--

commit 273944c4d557f17d2e09e91c6c7ba23952b5c156
Author: Christian Borntraeger <borntraeger@linux.ibm.com>

> KVM: s390: arm64: Use a sequence number in the s390dbf name
>
> The per-VM s390dbf area is named "kvm-arm64-<pid>-<random>". Two VMs of
> the same process can still get the same random number, and debugfs then
> fails to create the second directory.
>
> Use the new s390 scheme.
>
> Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>

[Severity: Low]
This fixes a debugfs directory name collision in kvm_arch_init_vm().
Should this include:

  Fixes: 90246e7d1476 ("KVM: s390: arm64: Implement vm/vcpu create destroy")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204091131.1506=
81-1-borntraeger@linux.ibm.com?part=3D2
