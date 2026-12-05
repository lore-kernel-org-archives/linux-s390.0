Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444375;
	b=3maXk07jqUYZujUA6TZXq44pDtjtDb4RYpy1T2lP7VX8GDxAoCop8c9KJjP+jCYnBB1U
	 cdcDxGA0O360ubCfuevZdKrV6se9/4LLkwlZsk5WayfCG/HRLD1csXtLI13Esy7amMPt5
	 pY0LzTSUuI+nrIemhVf5Zrv6Yfczxw4PwmlgvX0wwuScUlU0GGEWn+1HZujFcW7P/Q8NW
	 KXdX/bPOzkxb6CTKzfpMWxJv1RCiJh4BXetV44ADVJyHkq9VJmiP23Jth2pVg3BFpskhh
	 uMibPOHp504viQ95+3lx0F7b53Wo1NW9UolWEVYvDldM3ltAbLZKe2928zXWibLdqng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pjbSbHh5w2GnFJawFiqD3tjDS8K8EGbFa2CGdFf5WH4=;
	b=0rdHE3zBuXrlPy5LG5KE13PhMSULmgvzUK3baEA2xS0ItMJcLDsSM4LbNPh7iMvzPUU+
	 +iKD7t9BZj/6jhjpaX7IKzD1OZXnltGgHkX5dKkvbDO3kcvfB/E7RyORPbbLeXsJFB4RX
	 tVVq4LBFckPSXBrZQ5oMb47u79o+22pZbdQrvYKu8UWQfth+NKiRuvI1+POctToCmVr0U
	 0t+TUsjuPEeBhgHLMCz18WAoG588QHKMISXkFo7CCmHAE91G0W5DoN1YvLdBjqwr2+nFT
	 jewMl6+UMO0UQer20NOlm4/mcPK6gUHVCX80+e49Bv5erHoBuqsas64B+pJn/DG3O0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9jgC2Cq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF7F606A686
	for <linux-s390@vger.kernel.org>; Sat,  5 Dec 2026 04:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9jgC2Cq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D16EB1F0092B;
	Sat,  5 Dec 2026 04:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444375;
	bh=pjbSbHh5w2GnFJawFiqD3tjDS8K8EGbFa2CGdFf5WH4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k9jgC2CqqmclnMSGQJr6q4kmaDoqyd7D7WldkMeZirWCVc6QXOI71GcDbF2Wr4l8c
	 P+jI/1XakqBsjx+5i2Y6MbyUBBqEOp6U6ko0Ld8OaOA/DeNTyHiZKyqamUXqqXSymn
	 9xTAMlIj9NIZuOUAkDpjGxelQmbdb4PCN8h0W96ORaDGLMMXgwxbcr1VC+iBMqlMph
	 D7fj99wPZO38dbJGVoU3J86OvrhvG35TjHp26JlQ4RjLH5+nc6so36QIHA3PDd93DJ
	 kVvuKmAvCp4mpFsL/Mrz+/rF+0yCrfqw3Y5r2v22AAV409t5Dz4rdX245Ejp7/890f
	 apRdnjzTrYylw==
Message-ID: <sashiko-outbox-251078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] Re-enable discarding lazyfree PMD THPs and
 transient none PMD fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi Yan" <ziy@nvidia.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:19:34 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 9-patch series:

- Patches 1-3, 5, and 6: no issues found.
- Patch 4 ("LoongArch: mm: don't let GUP-fast follow invalidated..."): 1
  potential issue (1 Low)
- Patch 7 ("mm/huge_memory: avoid transient none PMDs during laz..."): 4
  potential issues (1 High, 2 Medium, 1 Low)
- Patch 8 ("mm/rmap: re-enable discarding lazyfree THPs at PMD l..."): 2
  potential issues (2 High)
- Patch 9 ("userfaultfd: avoid transient none PMDs during UFFDIO..."): 3
  potential issues (1 High, 2 Medium)

Detailed reviews have been sent as separate replies to patches 4 and
7-9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-anon_vma_u=
af_fix-v2-0-3d4c746e8839@nvidia.com
