Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984131;
	b=Go77F2rIbOEJcuLCdQWz2a8MCgBasY5Ulpd0hIafBfbB79xUM6H0uHlPQ793oc71HKXV
	 ilqwyRmZpYtyTtNu0g5g0YQVLPRKqQJ/wyVH0Nr7fssWcfjZ4yz3QOOcss7Enyk1hmKVU
	 PI8xslM32FG8R3Bu7Lp4mlfLkVeCRkxIyPu9brR4OFPbQyKxLfdSI0ur6Cg9TSLRVVBY/
	 uOeTFEe9YUgV0iW4GU4/y9fL4GDixbOPO24khIj5O5zHwQuMu0id5npmwtIq6oF17xP1I
	 ES/j4Ti8JoFvaGHdm8rwGyec+AtauXhmo5LBq3TUMKnR+AQ45JICDevBqFPtZ5pe+uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ctsrJ4rf8Mbcv2MhYCjwvBQZ8wvRg5czZryzhLOiy3Y=;
	b=alRNetmttXNpfALnZ7pOY5Qg53d+kmfs2x97J6bp+WmLI0SP/tEWeRU1+nbbd2H9ivqs
	 xy4apTgJFSS63HnOWjqAsY2zlgy+bkwLRLGCFoyxg5Bz81i5S3nfR/8z67lf6/CFmVtRh
	 g85qZbmt9rMHXBAH3oMzA7DF+i9+qqusL9So2wx+nLSAPb3OFlBcl9SNFulfOWaBxY7XK
	 rLHtB480mD22lOEkTIAVboYrhJ+nj8mnvY/nuw95NdmxMqt65JYiLKC9YEmeZDQ1OOLnl
	 k75wMS3zYcO13BDpM5vhqAJwwpRbtR5oYz5ecf1F7qo3e5H1r4eJio/6es6Zjz2LH5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRTIl9qN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BDE606A31C
	for <linux-s390@vger.kernel.org>; Sun, 29 Nov 2026 20:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRTIl9qN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D20B51F000C1;
	Sun, 29 Nov 2026 20:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795984131;
	bh=ctsrJ4rf8Mbcv2MhYCjwvBQZ8wvRg5czZryzhLOiy3Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dRTIl9qNxfLr6LPt/g0/GiH3DW4TZ92EWNLTn6rQtO7CcH9mKGV5pVYUiRBw7nyEw
	 Zolyziaak3I99Tu2srSi65/84VL57uisPYK3TQqnt1PuqPC33iAWpdsbaKPEvMONYE
	 Kgz/1P2QpcS7cK66YCbtairasGC3Mf0hTkwstDiZP6Ye+fvDQfMGvxaDiqXyJi7L1h
	 Ti6fTt3c+LbQhipjQo8NQsuFojy9VqHEk50Dy+/6jkh4MmlppDonFiDcFDPlcn4Nx6
	 jIDPTRJJhXBExuCPTDrHZeveacOOpXx1CTxWJrfeO2xlMG3Jx9vDHT4uE59wx8EZ4Z
	 bbHOxMNR4iLMg==
Message-ID: <sashiko-outbox-240013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/2] mm: separate the fallback to mmap_lock from
 VM_FAULT_RETRY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suren Baghdasaryan" <surenb@google.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261129202203.1183277-1-surenb@google.com>
References: <20261129202203.1183277-1-surenb@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 20:28:50 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129202203.1183=
277-1-surenb@google.com
