Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808691;
	b=pLDvxxuPqSTKk4wpyyVhAauMhxEB6+pVOf31ORKgtz4E+yTN+kPRheJ1yHMI8QjU5mrF
	 +aMLSqrf+cI8EduOfJsTM+QIZ3mVpOAnPRugpcN9egCzgAX0R5f0Laxszg+QLcdlMhcvz
	 MCC4SRmoe7/GE1ritrfKxj1OX3S0+NUVIqAFpsT3sLOoZCwANeFcIaqR/U2Ix+aqUq4wK
	 txZYSBugS5mTtXYK50tL1MzpIojeKoWt3+c5szoDElzVakrRQf6w9AKQyUcHFoDsnP6sK
	 Xk2slXJZfSuT4G0HJ0fHnVE4htMy4yQOjZooN7vJZt31X+pfuJPKHwMr/X5tzdX2Vtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808691;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JQBSIPdJ1PVSjFkpsQlgSjedBgoNYl6oMUrrMSjwMIY=;
	b=mkeL1e37I79tWG1CDtpje7tU/cDFP3V4zhr94YSP94FCbMqTgY9+ifwgAWyckDVFlSBb
	 w195jWqLKYftxjKtNDzlomkNk/1kgWfZc+I6VUIFauoOnh+u4yH+d6rlFgcblAaIvEFMM
	 7IhuDoXwK3Ke1N8H+xNJ+gzjEyKbRZ8ZhMOH8LNFCfh83XCzATDNrN32DggCSFw5juBSs
	 lR6R3FAMtqbHHg9CBxnJMKEIbt+9rr0OjVmewkqWXFDsHII5tqQDZNCVCrXuww7GUyJUN
	 eCTuzLm7Yw6EG5QwpCCDe4pbfFB4JT7Nh79fAx4tYV2CgTbeW86dFA5IevqKfLCZbxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFm+ON0Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2308606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 09:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFm+ON0Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1141C1F0092B;
	Wed,  9 Dec 2026 09:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808691;
	bh=JQBSIPdJ1PVSjFkpsQlgSjedBgoNYl6oMUrrMSjwMIY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RFm+ON0Y3sQszhsqxg9wKUV4KngcmZaS5Madh4Ysr6KZtlYDr6RU87OMZHMBkaTx0
	 ppgxsMFK/W41RcvLQCj/Fxv9juOtF2ae5UBk6CkiKzzHLYEaKTdJAVWT9bGEYBwe64
	 Cg+GSlV235uEzJ6Sz/uCE0TzmZg6FDZwqf3gQI4mqOpW2L6Q0rFZUL4arW3MQl/7OQ
	 rjOfWMvHPplSl626fn55MINhZxxmqayaexY/A3ieiKBcTs60+lHiIz2mjv4Ez+sFgC
	 oa9p7ZzU1uHuFSh3H7YXF0F4mOS1tlNPVCPb85MODUtXrKACYg+L2mvoP3Va7LB65W
	 7u2PM9js93dsQ==
Message-ID: <sashiko-outbox-258400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] s390/probes: Blacklist functions to avoid recursion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sven Schnelle" <svens@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261209080247.2906800-4-svens@linux.ibm.com>
References: <20261209080247.2906800-1-svens@linux.ibm.com>
 <20261209080247.2906800-4-svens@linux.ibm.com>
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
Date: Wed, 09 Dec 2026 09:31:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/probes: missing Fixes trailer for commit 975fab17399a
--

commit 5d5063d21248221b992205056ec72ade8adebe3b
Author: Sven Schnelle <svens@linux.ibm.com>

> s390/probes: Blacklist functions to avoid recursion
>
> Add NOKPROBE_SYMBOL() to probe_get_fixup_type() and
> probe_is_insn_relative_long() as they are called by kprobes
> itself.
>
> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>

[Severity: Low]
This fixes a regression from commit 975fab17399a ("s390/uprobes: common
library for kprobes and uprobes"), which moved these functions out of
arch/s390/kernel/kprobes.c without keeping their __kprobes annotation.
Should this include:

  Fixes: 975fab17399a ("s390/uprobes: common library for kprobes and uprobe=
s")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209080247.2906=
800-1-svens@linux.ibm.com?part=3D3
