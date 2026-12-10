Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908856;
	b=3nZ7J9Wr8uOS3LCVnV+AfcxbFc/p4dCnhgBb5KbXyntfO7hz5uQoRCRXik9Gp0M7+8RM
	 XWv9u5lDbSEMYhT6/4HYGc6QOiHkyHF0GwzuqCUI4cNCtFhhVguvOg7+dMzRxrf88w6qf
	 FUvQHQBonjrM9SCxc+eNiNDAi0mCIT8clKxOcyFWYrWXi2961QuSTtlxnKzBL8fJO7UzJ
	 LxtSK9ncHzt+eOFdNnicXMwTUpcKJZy4kPxt5DHk4AfsANpNOrCXy77WpoGmcDvsvKaiE
	 RrcLiXTsKS4EemjAnY/FNqGY4m1oD4F7y7qYK1pOBs3jOo0JnghmVLnAffT2hYsjATw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908856;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SiiZKSZdMN6xPY7GM1b3959DBj8G6ZU12MlJgapfCxk=;
	b=kMl5FEUBrMCIaUQ+sKGfwOrV/lpKiscOQ7bxx36qI34PcsUlFLqg5gEogm/PkH5TEtdU
	 cpqKgQ/SrG8AlS2B23A1TR+8OevXbeki4fH9IrrYffu1KKZ8Cuq0OgqoEyefzdH4WVnFP
	 7djsvsB+TdsjBDwQw70jxotBWQztWw5L5SkcVWgFdfDCKmkliiOVz/wFUcwuEkD7dqYwy
	 i9DQBnN8gQJI2Hu1+MUwEFh6y6SlHCgHNuF9cidEgQIiBpfeE73hfRgPWnh3YQP4tVoEz
	 ASWJltp2aG2/fwK4ysxuCVBDqKRkUyznQRaO37hQ1XipUWCNynkcwZE80wP3KSpjLNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFX0AXIX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D097606A32F;
	Thu, 10 Dec 2026 13:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFX0AXIX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779671F00A04;
	Thu, 10 Dec 2026 13:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908855;
	bh=SiiZKSZdMN6xPY7GM1b3959DBj8G6ZU12MlJgapfCxk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bFX0AXIXh3zA4uvVo3gboPBnffLOS/iqPhwkFHFGQsjeUogDj1SXIcrDA20wlzE8e
	 JA6rX8XcFZ885ioIHCcEKp6q1SWsv5KhAa95OSlO7jaGXczkVb5XdWNwpjijxdJqA8
	 jaaY5jb1Bujdzs506Y2LGVBk6rQtcGMtyvs5Np/oZFA5LWZ6RPy2RYg896xe61tj3d
	 pWmtlfUhcJsebeRgmlWRHYSYA16228kLQYR8m6XgqgsVABLVBGxxGeM8iRHIdWMgQm
	 KB/m5HLu2roLjoiRnkGmb96x30iQMPlWhTya4UlmT23xTq8IwF6KnyqQub7Awx/hPA
	 cl0yXDov+CUgw==
Message-ID: <sashiko-outbox-261141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/1] KVM: s390: Enable 1M pages by default
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210125841.173806-1-imbrenda@linux.ibm.com>
References: <20261210125841.173806-1-imbrenda@linux.ibm.com>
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
Date: Thu, 10 Dec 2026 13:20:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] KVM: s390: missing kernel-parameters.txt entry for kvm.hpage
  default change
- [Low] KVM: s390: commit message overstates default hugepage effect of
  hpage =3D 1
- [Low] s390/kvm: hpage enabled by default without checking
  cpu_has_edat1()
--

commit 5183e58f4d5b96490122dbdbbec53cae718b7917
Author: Claudio Imbrenda <imbrenda@linux.ibm.com>

KVM: s390: Enable 1M pages by default

This commit changes the default value of the s390 KVM hpage module
parameter from 0 to 1.

> When userspace uses hugepages (e.g. hugetlbfs or THP), use hugepages
> for the guest mapping by default.

[Severity: Low]
Is this commit message description accurate?  Changing hpage to 1 only
allows KVM_CAP_S390_HPAGE_1M to be advertised and enabled by default,
rather than using 1M guest mappings automatically for hugetlbfs or THP
guests.

kvm_arch_init_vm() does not set GMAP_FLAG_ALLOW_HPAGE_1M, and
gmap_1m_allowed() requires that flag, so 1M guest mappings remain off
unless userspace explicitly enables KVM_CAP_S390_HPAGE_1M via
KVM_ENABLE_CAP.

> diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
> index e9ddaed915d67..ac4008de08b2b 100644
> --- a/arch/s390/kvm/s390/s390.c
> +++ b/arch/s390/kvm/s390/s390.c
> @@ -212,7 +212,7 @@ module_param(nested, int, S_IRUGO);
>  MODULE_PARM_DESC(nested, "Nested virtualization support");
> =20
>  /* allow 1m huge page guest backing */
> -static int hpage;
> +static int hpage =3D 1;
>  module_param(hpage, int, 0444);
>  MODULE_PARM_DESC(hpage, "1m huge page backing support");

[Severity: Low]
Should this patch also document kvm.hpage=3D and its new default of 1 in
Documentation/admin-guide/kernel-parameters.txt?  That file already lists
other kvm.* module parameters (such as kvm.ignore_msrs=3D), so adding an
entry with its format, purpose, default value, and [KVM,S390] tags would
keep it in sync.

Also, Documentation/virt/kvm/x86/running-nested-guests.rst still notes
that hpage is mutually exclusive with nested and must be disabled to
enable nested, which now contradicts loading kvm with nested=3D1 under the
default hpage =3D 1.

[Severity: Low]
Should hpage be gated on cpu_has_edat1() now that it defaults to 1?

On a host with sclp.has_sief2 but without EDAT1 (for example when booted
with facilities=3D!8), kvm_vm_ioctl_check_extension() now advertises
KVM_CAP_S390_HPAGE_1M by default and kvm_vm_ioctl_enable_cap() lets
userspace enable it.

Although no 1M mappings can be created without EDAT1, enabling the
capability clears kvm->arch.use_skf, forcing
kvm_s390_skey_check_enable() to intercept and emulate guest
ISKE/SSKE/RRBE storage-key instructions in software for no benefit.

Clearing hpage in kvm_s390_init() when !cpu_has_edat1() would avoid
advertising 1M hugepages on hosts without EDAT1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210125841.1738=
06-1-imbrenda@linux.ibm.com?part=3D1
