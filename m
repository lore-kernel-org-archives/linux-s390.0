Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960469;
	b=EqknONiiVJG8VwVpJzg3aV1Wy7V3JxoyTJWg8ucDYSEnsJymGvpsLh/hww8c5Zk1buFI
	 PLC7FTJVJAvQYTafioJX+KEy0dVf4LNo8/tmCEz5n7RVtT0/T23EdKg3cKJX9GrlCrsCI
	 uqC0/ZWKTpgWiy+R1wqhd9sp44A7n36e1qGb5HxrtLomAaytx2bnU4uP24cpxzZ+XwRD2
	 0bQxrTUMm+UHHnBdHL6ymB5bz32nhxVsn1v+6dopSpsGAhshzCtCmmX4ass3FWXogEGpy
	 Bsdm2JWWVnlfWmbGpSeg6+Yfl7J+TRKxsYHJLsxUegZSJ3priL/3jFGUUJ8NXq3Docg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960469;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Imnt+te/eTDgXS5OGA09HfiEoGm4H4no/tqUvopZ2Lo=;
	b=GHYR8fOfO1wUa+S69E9+r6e69IFmtRqjAkqOg2Y0RjJZPwtdlhUGH+HA9HT69nBboqIJ
	 b3ykVsMLcQvC49XReyuSk64GIdcQDjx9PIZcNwi6lfU0dW4Yc1tRDfWFSVWEBi2it6OPO
	 J/XKwoTJRWHblV0BDmHqL0x2xGvO6Qc3EzZmLg+nJBHBoQZG6+tOv9oQ5sAFehJ6KlPnF
	 /1YI7YPZRp7xrqiMTZS67anKl8KFiL0+qJ53jm/B1wrRukVmiKN1bzOqSz+Eb1jR4Xnid
	 oaqHgwPYa0h30zYSYGdeR24gn6RPn8CfV/kgCLD4ut8MW2SknYep/DFI/jZTJa5w80A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnSeWBQb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FC7606A33C
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 17:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnSeWBQb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7E091F000D9;
	Tue, 22 Dec 2026 17:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960469;
	bh=Imnt+te/eTDgXS5OGA09HfiEoGm4H4no/tqUvopZ2Lo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GnSeWBQbjXwwu22jFCdsBdJ7cTRIwW6Fo47hKfkqhq+FF8xxlNuizXpK5d3XkG9LK
	 zzvaeKWvZMOVwDc7fZ7rI8DnO3zHHg3OLv7saB0InnrLzJGVKB6V6Y+g73v6zfawQ7
	 b2dRNgSBNWnAOQdiCJp+NyUOeXWtlnBKhfO4UwKDqifth0uxQvGyzevkmQrHsRh6Cl
	 4xI+/IDst7ZSL2JXp2VwRlkHiXsT2Urfs/W+sBdmcYquPgJ7ZMGTinQXInq5pA91Z8
	 m1bED0tkAs+OhRuYDeBYXARFnr5ddECoz1QOci2xASfm6YHEl/gnedkpt8zaWU5pUN
	 nr15DPCLeAQaQ==
Message-ID: <sashiko-outbox-284726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] KVM: Don't treat guest reads as writes in the async
 #PF worker
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com>
References: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com>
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
Date: Tue, 22 Dec 2026 17:27:48 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("KVM: selftests: Verify the access type of faults han..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-kvm-apf-re=
ad-faults-v1-0-6264215e2c1c@samsung.com
