Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296264;
	b=CVX7BYkeuzHNvLtHgQuucVao7h4u8Zo466H6jJl1IESdNom36BkwzQcPltWA/7aGwgVL
	 eggZRZMp1WZB7wfXiDZUUb90OejO8QTPRtTICmti5Lr2u48magfeFQTdgvW7+G0Ba8vLA
	 tUqdSDsdXJA7oRjv5GojlyH6oHRxFggF30McF3TCSYSWMTx8IFAImZedRexkUgWJ4zBOD
	 YOk+ahvtMPqEqXZc3z0GY3jB/P7Zgc39qlnCMv9Hn6dTT4rrsVWnf3Jxgs5jNp1VtQ3yc
	 j5PLN3yyuyQRtaEsdlCz2pxsI+V+KBqjeYvofiR3KkvLSCDWa5bNOj5kwfkUv5scs9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cFNleLOMR/ScLEeZ6r2cXHN7DC5tWJP4MnKvLO6fOpM=;
	b=p8M+PtFd3no40BHpjeSHBJH4SEz/UVGjEyyH9zOzUV4Fx8DCfgyRU7jgXwv1/+h3gVSy
	 QaSIX0ivGtdy/EHHBAHLF5jUxyUD1S4CPNpF5Eq3OtjbCljg4t1On8zA+YwtEAHGCBbBF
	 lRnb+gWsIEesY/7fMJ/OOgSQU03Jn613I3IkjnX7njVv+/mhdI5YoNKBmeYoiq1RbbeLQ
	 U5vxfzLvXNf/FG+0u02D7/XpCnJYzXDxgJ3tNFuxaX7cTc9mWfc1C3B5l6pNfFlaztmpT
	 sfyMwMjE1dLIcItsUIAHuEDve4ujtvWHNXk6hVPchZWkuuNDqYmzcqG443uKs66U3hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEhc5iCE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6BF606A322
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 11:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEhc5iCE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCECB1F000C1;
	Thu,  3 Dec 2026 11:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296264;
	bh=cFNleLOMR/ScLEeZ6r2cXHN7DC5tWJP4MnKvLO6fOpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dEhc5iCEV3DJqdut0tWwJYxpOVUrpeyzxGaVRmeO9R2rCBAEDSunioj0Mp+eNA3kq
	 Nr4AQTWZ1DSrCLEpwcLS9BX50OQy83gj0DpYN++Vls1wX+VoCotd+rkbjs7omuj+qk
	 puNdy1GR6pZvBjfQUUUChy9qykE2i0bgNjKK0Luaa9v9x2zwCPDcUySTnpXGKa3MDL
	 rEQR0hNgiDQw8IQrYD1Eg2sTthHWyNpzgHjSONIW1RO+IH3/SkPSHRgrruTHC0wjki
	 yaAQLIFsbWzrWSYiERXuzXk2LHO1rtiGTZCa0PkDJ5eGi/PdAgcCNHD5hUcSshm96k
	 3gtZwNPGPSSZg==
Message-ID: <sashiko-outbox-247650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/17] s390/mm: Large kernel mappings for vmalloc and
 execmem ROX cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261203103345.1206548-1-hca@linux.ibm.com>
References: <20261203103345.1206548-1-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 11:11:03 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 17-patch series:

- Patches 2, 3, 5, 7-11, and 14: no issues found.
- Patch 1 ("s390/boot: Initialize asce_limit for init_mm properly"): 1
  potential issue (1 Medium)
- Patch 4 ("s390/vmem: Use generic page table allocators for vme..."): 1
  potential issue (1 Medium)
- Patch 6 ("s390/mm: Implement HAVE_ARCH_HUGE_VMAP"): 1 potential issue
  (1 Medium)
- Patch 12 ("s390/pageattr: Mark intentional 4k kernel mappings"): 1
  potential issue (1 High)
- Patch 13 ("s390/pageattr: Collapse kernel mappings after changi..."):
  5 potential issues (3 Medium, 2 Low)
- Patch 15 ("s390/execmem: Add EXECMEM_KPROBES range"): 1 potential
  issue (1 Medium)
- Patch 16 ("s390/execmem: Add EXECMEM_FTRACE range"): 1 potential issue
  (1 Medium)
- Patch 17 ("s390/execmem: Enable EXECMEM_ARCH_ROX"): 3 potential issues
  (1 High, 1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 4, 6,
12, 13, and 15-17.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203103345.1206=
548-1-hca@linux.ibm.com
