Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646751;
	b=NvOL/UUG/JE7hb3qx+Z8vbnX2fZvg5mIbt1G/ecAcn916HXLB8/zhbFgF1IAh6J7ajGz
	 xdpNyBYPmgo6mpPbsHy9fvK7f/4MVINxPoc0rRC4D0W0vA52QQeeU2vLmJJTVT7jkBzYm
	 3kuBjTQt+WxLagyg2HTBm595kfSwohWC6Fv3c75yNJeW1d5kwk3bjPSWJBAuLI1Wvv9p5
	 lS8S8G8rpAQYF3IjEdk+R5nd1NZjmfOS7XBuTlYpAiAAUWL+yC7Iglm+mpoHh6MGqJGKZ
	 7MaHkeJ1b90Jm9yMn+Rr5SGSSWj6+7xRysl1QO9pPUo2lCY4ROHXDAYWP1M55DzFxew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NlKNzpfVCN/pjaIWq+eB+4eZ4GydbotulhXFzSWxwqQ=;
	b=aoi1DLz/ISh3a7g3pNen/CXMNt/6TRRhkyyRVvJeQ12VAmHLQoVwN16z+l92IJ2iiYus
	 0ZibJ32+1L7H7oET1N0wBiw7aoopIp1mVzOOWv9CdG8vwRMdOw3LH8qEcLBT00Me2EoCm
	 +lvDz2PJMLU+sq1+9wmNb8PPVIhWyFDlpVdFQKboyKiD6xjHHuqJhufJDVn3Vi87pXXRa
	 X2cRqIQkydAOD+zdSxIE8vdnkS97QUEhgrn8/vyy250KvQW1PenzFoQGcSBuZNynVGOOz
	 7PZdk8nTxEInkkp/VaINdNOA9urKXJHY7EOq+K6efnOCDuVWbY5kiulTebHLj7iR2Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EV3IpTHW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DAD606A321;
	Mon,  7 Dec 2026 12:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EV3IpTHW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B99A1F00936;
	Mon,  7 Dec 2026 12:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646750;
	bh=NlKNzpfVCN/pjaIWq+eB+4eZ4GydbotulhXFzSWxwqQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EV3IpTHWrzZj42NVe3+MQ4SrXk2e2xhJDRm3tGlRT4fhC37lWWOAx590gA1utIgLP
	 Wzkkuc5cOnTp7jdmAGP9uLSk3XJqgBVtryZZqF8PNAtVmGgw0ft0aEXdZDdDRbtbuX
	 xF6emfXOZ5b0nSDyKizXsqLL3kmWMH70HybL7kRvJ+1BneWPFbMBtz4RDpRU8vDU2r
	 iKth+Qbl9piH+6IgrdgdF1Kq3LqASaE5sRaklXXpaju61m3HSL7RURPlhGYOf8WYbn
	 NMdRzBZQJ/ENCdks6+0cjtOAWNbHsHEpy+dPP9irZIyeHRxYBtP3yrThtiMzAU7tcc
	 ihEBRKhgTE9eA==
Message-ID: <sashiko-outbox-254026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] KVM: s390: Only allocate page table when cmma is
 enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207115911.155224-2-imbrenda@linux.ibm.com>
References: <20261207115911.155224-1-imbrenda@linux.ibm.com>
 <20261207115911.155224-2-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:32:30 +0000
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
- [Medium] KVM: s390: omitted DAT_WALK_USES_SKEYS in
  kvm_s390_faultin_gfn()
--

commit 5812112617dd8b97a2ef9b41da89b6f53278b024
Author: Claudio Imbrenda <imbrenda@linux.ibm.com>

KVM: s390: Only allocate page table when cmma is enabled

For guest-originated faults on CMMA-enabled guests where no leaf table is
present yet, this commit allocates only the page table via dat_entry_walk()
instead of also faulting in the backing memory.

> diff --git a/arch/s390/kvm/gmap/faultin.c b/arch/s390/kvm/gmap/faultin.c
> index 2e93bd563d5c3..cc03b58f1c9db 100644
> --- a/arch/s390/kvm/gmap/faultin.c
> +++ b/arch/s390/kvm/gmap/faultin.c

[ ... ]

> @@ -67,6 +69,24 @@ int kvm_s390_faultin_gfn(struct kvm_vcpu *vcpu, struct=
 kvm *kvm, struct guest_fa
>  		mc =3D local_mc;
>  	}
> =20
> +	/*
> +	 * For guest-originated faults when CMMA is active, if no leaf
> +	 * tables were present, allocate the page table only, do not also
> +	 * fault-in the memory.
> +	 */
> +	if (cmm_first_fault) {
> +		rc =3D kvm_s390_mmu_cache_topup(mc);
> +		if (rc)
> +			return rc;
> +		scoped_guard(read_lock, &kvm->mmu_lock) {
> +			rc =3D dat_entry_walk(mc, f->gfn, kvm->arch.gmap->asce, DAT_WALK_ALLO=
C,
> +					    TABLE_TYPE_PAGE_TABLE, &f->crstep, &f->ptep);
> +			if (!rc)
> +				return 0;
> +		}
> +	}

[Severity: Medium]
Can this dat_entry_walk() call silently zero guest storage keys across a 1M
segment when storage keys are enabled?

Because KVM_S390_VM_MEM_ENABLE_CMMA in kvm_s390_set_mem_control() does not
reject enabling CMMA after KVM_CAP_S390_HPAGE_1M is already enabled, a VM
can run with CMMA, 1M hugepages, and storage keys active at the same time.

Here dat_entry_walk() runs under read_lock(&kvm->mmu_lock) without
DAT_WALK_USES_SKEYS.  If it sees an empty segment entry and enters
dat_split_ste(), the retry loop splits any concurrently installed aged 1M
PMD (old.h.fc && old.h.i) even without DAT_WALK_SPLIT:

CPU0 (guest fault)                    CPU1 (non-guest fault / aging)
kvm_s390_faultin_gfn()
  read_lock(&kvm->mmu_lock)
  dat_entry_walk(..., DAT_WALK_ALLOC)
    entry.pmd.h.i && !entry.pmd.h.fc
                                      kvm_s390_faultin_gfn_simple()
                                        read_lock(&kvm->mmu_lock)
                                        gmap_link() -> installs 1M PMD
                                      dat_set_storage_key()
                                      kvm_age_gfn()
                                        read_lock(&kvm->mmu_lock)
                                        gmap_clear_young_crste() (h.i=3D1)
    dat_split_ste(..., uses_skeys=3D0)
      old.h.fc && old.h.i
      pgste_init.pcl =3D 0
      dat_pmdp_xchg_atomic()          <-- drops storage keys for 1M segment

With uses_skeys false, dat_split_ste() leaves pgste_init.pcl clear,
initializes all 256 PGSTEs to zero, and returns without calling
dat_save_storage_key_into_pgste().  Later dat_get_storage_key() reads return
zero and subsequent fault-ins overwrite the hardware storage keys of all 256
frames with zeros.

Passing DAT_WALK_USES_SKEYS when uses_skeys(kvm->arch.gmap) is true avoids
losing the keys.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115911.1552=
24-1-imbrenda@linux.ibm.com?part=3D1
