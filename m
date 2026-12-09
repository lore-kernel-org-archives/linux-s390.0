Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809255;
	b=GHy8VUoDTVomczMBKIOwhJ44yo5SlavR7Kyy/9OQZLR+PLXhxWhCzs6U9/gaL8In37AZ
	 q4aC6BosuEUPRIz5GZ0s7vYZFWTxSlA9hFKLM0GCkHxfxvQRbpSW3ZfKqDn+2TRHTsvuT
	 NkcxcJ4OUEV4RjHmPs4K6kkAzVedk/JvBp8Ri3jhDNJ4Mw7aJ6fg9kea1PA1n2e/0+G6q
	 /2CTKLOlzf2oGu1hmHYfU3skUzulO7ULiRQTQ1QSYSjN8rJfrfFM6nZDkvvzk5pTlSPTZ
	 lxXBAKze8bHpyeL9EmuzCJWvUyIzcBRFyYkbdeeQLaY50aOVITDEz17FWkwCR/coxtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809255;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=djH/QlOtMxz0PL//JP74bkfSxTn6HviqnPHHP3H92xY=;
	b=IosLDVsgfG6ZRHdZLnhf/DiEOenpxEibOxqxvGF9RbLQz6abmgs17AnGH/jdWohU8wo3
	 +w+J2Do2hvyi23BrY9qroMaTy7mjFPKAZ/3NkHLfo/kdDxH5BfpzQN4rA2CKq0rlpzzx6
	 S8xmPPhxENqLWsRObamEDg9BGtPdFoQEamn4UaCDRWMIdT2o8bD0htBK0Y2eqHJmcIEYa
	 8hLIh7G1wEYpsPtFgv/wAvuNijRi1un9ZZ2kq65PyvN1hQ0f0DOP6pAf4i1ukxhYijtev
	 UdtaYd+Yj0FZ3JLa/0yMH+pAcjsgyF6JZX9p25sFzsSnacDgyvMH6KzmNtEv542kCbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZwVG0d4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DD7606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 09:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZwVG0d4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E63EB1F00936;
	Wed,  9 Dec 2026 09:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809255;
	bh=djH/QlOtMxz0PL//JP74bkfSxTn6HviqnPHHP3H92xY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gZwVG0d4Wy8WffibQ6DsbzgY7Xoc9drc4DH7ELmyEOu5ukSsEP+5dZXCZLP6zOwtW
	 0wXnMamteImac4VOSZ6HfO4+rA0DKsQ0wJl5walilrEd1q/XvHTMMq/oUDmw3W8aRa
	 5077wgi9hj73iGYNED9YwtSIyG3YEUhFSoc4XQu7GPAiA5EVhL40JrA6eldjZpVD7A
	 mw6M1To47h7OeJnM35OzF3PLuA3rAuPxJNDX7Rl0bQQ8205ZQ7HsP/B+8xTU5JmEoY
	 fc9mem2U94PRNF6oTNJKmbO5eRf5NTnZWjF+5ivluRInPAKjRRBBXCGiC/YKR0DHYo
	 +e59SCd9B5kYQ==
Message-ID: <sashiko-outbox-258419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] s390: Few kprobes fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sven Schnelle" <svens@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261209080247.2906800-1-svens@linux.ibm.com>
References: <20261209080247.2906800-1-svens@linux.ibm.com>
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
Date: Wed, 09 Dec 2026 09:40:54 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 2: no issues found.
- Patch 1 ("s390/kprobes: Ignore per events from user space"): 2
  potential issues (2 Low)
- Patch 3 ("s390/probes: Blacklist functions to avoid recursion"): 1
  potential issue (1 Low)
- Patch 4 ("s390/dis: Mark insn_length() __always_inline"): 1 potential
  issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209080247.2906=
800-1-svens@linux.ibm.com
