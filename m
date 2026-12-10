Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907367;
	b=lbUu98lkq7eTBfjB0apx2KMNWXccuuWI6+eQNjUjPFbxL9zuT0aOLovphEr8l1hkiJAv
	 zh9XVkJE6+e147ieizTCOLeCKKZqVo3G7krf+W1PICS7+Nd2HOjnf80kunZQ6yFHvA9LB
	 Iib2cuyA2ya0LmgiNe/U07lnHbMjjIyavNZ/tKam06DuMPXQx3WzXWNjSbduqgg0gbFx5
	 cDahenwVvcAvDUSYmhNPAsAf2Qp9EtnY/BopcIUhNQfV/m4NMsiK0gI1kZFAMVs8sXFUC
	 qYujcoRq9Q17Z48jR2efy/OKEsjIv1N17krFLvXvAFOJGeduNM8gwW4eBJ2SdwzoufA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907367;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Content-Transfer-Encoding:
	 From:Mime-Version:Subject:Date:Message-Id:References:Cc:In-Reply-To:
	 To:X-Mailer;
	bh=xhKpp5VmstqPF+ui4IP6+NJabKXlBlPlHhHcLHw9xlo=;
	b=IpnCtByL9UvwevZY6sA83RM2wPhiWIlLdl0/VMqNyB/QetSa4mPWqyuJL4zRPRGnEyR1
	 +dpXIBbW45HUv01oxb3jggR3IrI+jIAANT5MGeUaAl4FukErO2JR7d6tJ8l9Y2xMpTlmH
	 N+9vnVPWY0kcWv9a0QWZQyIR52jSNtFowxtVSSzMy0ftyioC2gvBnwIlmJfDZnQiVvfUQ
	 FDDt3XjyC91qJg68uB0+a4NFLM/BNGVozvZtARl0Ceq1oV67A9mRg6v0zZ2E8j9fRjbl3
	 ALXQx1cBjD7T3Z0RJnirXj/Y6tUlWN/hlwPea8VtEGNw5MpFBoBOrfpnVMmlsZ9Dyfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X3o8VjIf;
	arc=none smtp.remote-ip=91.218.175.8
Received: from mta0.migadu.com (out-8.mta0.migadu.com [91.218.175.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69350606A31D
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 12:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69350606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X3o8VjIf
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xhKpp5VmstqPF+ui4IP6+NJabKXlBlPlHhHcLHw9xlo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796907364; v=1; x=1797512164;
 b=X3o8VjIf4Q2t84ezdNackVhOy5QaijbiFaq+WiNd3PaTcpjyXS5yDn6KI9pUPjJOdhTfyGpM
 WhQY/XGFClj4epIRHOJFlagmM7FjGa06q4pTFOl+KVZ+L+nmxp2YDyXV3paoOUcBrgYiOXp640z
 NwBmCRpNUUYWMgINUlRI5q9s=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 373cd1eceb29a845;
	Thu, 10 Dec 2026 12:56:04 +0000
X-Mizu-Trace-ID: 373cd1eceb29a845
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Muchun Song <muchun.song@linux.dev>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v2 7/7] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Date: Thu, 10 Dec 2026 20:55:38 +0800
Message-Id: <6DC78405-5D2C-46F4-881C-A0F5090FF784@linux.dev>
References: <20261210115613.2684136-8-hca@linux.ibm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
 kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210115613.2684136-8-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: iPad Mail (24B156)



> On Dec 10, 2026, at 19:57, Heiko Carstens <hca@linux.ibm.com> wrote:
>=20
> =EF=BB=BFCommit 64e2f60f355e ("s390: Disable ARCH_WANT_OPTIMIZE_HUGETLB_VM=
EMMAP")
> disabled HVO on s390 because the HVO code performed direct valid-to-valid
> kernel page table updates via plain stores, violating s390 architecture
> rules.
>=20
> Now that generic HVO provides vmemmap_update_pte() and
> vmemmap_update_pmd(), implement them using the existing
> ptep_replace_kernel() and pmdp_replace_kernel() helpers.
>=20
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks=
