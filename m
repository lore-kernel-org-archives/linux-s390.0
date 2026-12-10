Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920930;
	b=S1qv91DupI+95GwLCUNeq1yXlpxIcUAXmlbiQ2ZaRZCpmX1Fsh6DR5VMSMdIJQZ8Uh/5
	 0xT8RO8MM0cIUDhp1teCaTUNmxSTTo0PGUP47RoahxB3eZwcMNG78TgSTIYGG4ljZ+Huf
	 9I9kSTCXn+5p5e+3aPHu0nXfM4xZTuGi9kuX4IhVIKZEK+S0rUCD0tP9BS5s1M5DrMJXp
	 srM6ctQ+a2UjMv6lwfz0k9E+aUEWrURV1awlcMqDoC3dTAM7fhJUDzXDjMIdJHsrU/C5L
	 qYXmegvrdW2WvLAfjod+ycfkrjwdQr/ToUT5YHj2GX+877Y+R2Kr68IhJhz+ZAMVX+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920930;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=NUkhma4xjOEjM6bXEBEeuiTd7IJXli1ezDdqGsQRjwU=;
	b=h3jQT3hIM2uqCePN9gAGZlh3gGkKR4ZIqxQJppyvxqvBExBvKdPGLThJTQMfpwmfFDV9
	 gmBDr1/+DiNFzqjQwlGSaUo1jwY37X4VZ0k59pxgrIWPgrQkhFspSb/iLUx2KfO8QRJds
	 YmVpBvyL6DQDoQvhaXKuHNqmVuRlrJThZXXZGn9ftVcYcm+WhbrpRlHUvkNQMY8VxIlbo
	 sYNWOM+AoXU9EXrebb1BLEYTqQHbd4jzXzBPxdC0CDReCuIPE5YVN7rTwIrHENfB4Fcpq
	 S50OGYiQgMh7gjod1u9RiHudo3OV98BXYsUn296uxKHhA92gDnWT/C7RxIwrdsqJAhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsLy0MDb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AA5606A680;
	Thu, 10 Dec 2026 16:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsLy0MDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DE131F0092B;
	Thu, 10 Dec 2026 16:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920930;
	bh=NUkhma4xjOEjM6bXEBEeuiTd7IJXli1ezDdqGsQRjwU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=OsLy0MDbuZ+Hl0n3PIJgFLY8Kp1GNN4ETiG5vXs43PNZmNSg6FyWpG8v1TTj3bxSP
	 XKZhp44J3L+rQeBRlZ5s4tPaSkK0s2YGTzUz6iCtm3b6Q39+srrJdA2uo75PI5HAKu
	 +QD+zrRMju+OUiyXZirimTnQRYEFtuTluIgeFJTxTRhSF1y0+e9TL8/2j4ecFUPQv/
	 Xd4ZWgSiZpdEudqHLqlsQo13qXci6NNIaQPsA1Nn1Vpw3MWK3j9sXzpXO+7j7kP0WR
	 D67pzNSDsd7VBcE6AWGV3vtOJTOIFVjk3qQBOklBVtZtmMtP9FxvsyDRBCT1Kl3pj8
	 YjZhfpJNvpPyQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1569838068C5;
	Thu, 10 Dec 2026 16:42:10 +0000 (UTC)
Subject: Re: [GIT PULL] s390 fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261210162224.3350178A59-agordeev@linux.ibm.com>
References: <20261210162224.3350178A59-agordeev@linux.ibm.com>
X-PR-Tracked-List-Id: <linux-s390.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261210162224.3350178A59-agordeev@linux.ibm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git tags/s390-7.4-4
X-PR-Tracked-Commit-Id: 7c102427a00a2521b5a43bd4c9024de6d90b53c5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 15e8f9651c2027eaee7a0db01a8a219876f47287
Message-Id: <179692092874.3254094.892706262832176158.pr-tracker-bot@kernel.org>
Date: Thu, 10 Dec 2026 16:42:08 +0000
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Vasily Gorbik <gor@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 10 Dec 2026 17:22:24 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git tags/s390-7.4-4

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/15e8f9651c2027eaee7a0db01a8a219876f47287

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
