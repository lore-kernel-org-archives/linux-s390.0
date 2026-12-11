Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949203;
	b=QrZ4WQED0SOLFVnaXE+7Dh8Dj4+vDtrmfqU9LemvHVegE8Zob57P/z+ik7j5cHZK2ee/
	 9IyubgyVDN8z/4QeMP7y2uoy4n6/lPxayErihkx5Rsi41rtpko0db/xWodkb7mI8eZnsH
	 0fBUJ6rwXtSeJYbefqx4piL257rZdAkcoJiystFuDMhsyhimPei3jWMJGFFkSFEe9uBI7
	 FPayBNTmy5d+4jegblqrMC82Yty54dL7lkHSpWVPvBKSBLtdnTl8b19dtTafax9HlqIdY
	 5DxWbr4X+6WPVH3EuI2aBQdFJXGiJmLxy55279u6VzFBIYqRE5t4yc6T4eca9yB6pWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uGVUzq7Tr1o5E9AkQ13iNCJs+fqx8MAakfgTrhXJ6ZI=;
	b=5qCmFEkdF6Xt3dVnV7+y+8SvRCjZVWU47zyWYVDGQGaBmnXbYL4mzF0FjRFdrXPHTrYO
	 mV8d2OdqKHB2UlQT0y7H2wt6eJo468wIiocTFzEosWINZXi7zCGNaBX6DkxeSUWOEXbyY
	 ywD267rQtE4Da60oxvG1DelUfHSK0mzajmfUH/l3HjdPhxXbPj0F/wp4nWNeSUcogWXh7
	 opzk4oaL1XW249MFW6RtmxyUhEuhEGz2UyXJ3PqIkdFAYe850slXoSD0JMyMbPCHavttQ
	 DQIopuSD4/LoTTCL9gKX3NUr4Q6ZFf7mEQ/vQMhMVMkZQThHpIzmeKJPIJSanIihd8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwZiQfun;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F18606A31A;
	Fri, 11 Dec 2026 00:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwZiQfun
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 335EB1F0093B;
	Fri, 11 Dec 2026 00:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796949203;
	bh=uGVUzq7Tr1o5E9AkQ13iNCJs+fqx8MAakfgTrhXJ6ZI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FwZiQfunD47DqH0B22mWUJlQAabe9vzWJOFsR1KQm7V1yHt7G4s0qqTiF023zDcBP
	 j7c0TqysxEy0PO0LO5fkKsg/2IEL3OuSok0hP+NDeqcv7HCAVT9yxCDlN3MrTsrfj6
	 JZ7Py7MhqPW3G3zV3MOa+aQ6aZlZaUiFYpNiztvKIsDHvajtN69fOP411XRjcUc/rz
	 Rr0dot7kQCgQN7oEB25XxaQ+jn4yZ60ssnssWBjyR9qGuPkz/E9BNlzDRC2G2KeiQk
	 fT61nO+qOCV7gbrbWLDtEv13R9S6wkF8bj4FClau4J4v98C57lmHy5ebylH0PSt/sl
	 yGMyCwGLxlGSw==
Message-ID: <sashiko-outbox-262255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>
Cc: linux-security-module@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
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
Date: Fri, 11 Dec 2026 00:33:22 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("mm/mseal: seal system mappings in __install_special_..."): 1
  potential issue (1 Low)
- Patch 4 ("mm/mseal: add no_mseal_sys_mappings boot parameter"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796862702.gi=
t.chris@chrisdown.name
