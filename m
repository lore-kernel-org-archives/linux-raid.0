Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982842;
	b=ZD4i6e4SMc2HikOw7/iiRrHd+ZAtA/BvlfdtK/2DN0XZq1zsCtz2q7dD/9S5pkDodDZe
	 j4S4lzvVhSsf4Fo5LUNjer3OMWuKdXaz0TQfVTBkqqFYl/Hok3ke9DMMVRj8zb/k63F/H
	 Pd+DNgxEzN+XDl3qSlTaaB1FRY56Kf8cY1kmjJlrYZelMMx2xDvKuRhmEi/9fVvgadYj1
	 hfLk5ygxYV0SRuVeGzJ5C1RkpucvFIdoPVI8rXbecXDAJixew2RDMRzXGlJyH/xobUaIL
	 otmqpo7Ym0tI2XTq0+bigcqYqfSXP2XMgZcJnjKwaqxOPgdosmwXl6sAjRdURYpNSUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982842;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5SSWVNuNS3Stx8l60lK/j1QsCO9uwKKJxU0qkBSiWvQ=;
	b=ohcXAKlF455eHAdJ4ZfCK/2P8aJaSb3wO0Niw9mZ5fqcnYVdzt3b4dQMs9KD9jV5NJYI
	 QZBWm7Z9oFZtSqEgq5ZkpGf2LbMVn/eSVlwH3kQBIsK8xWSoG+QdcxUQjRphooJGzYqfu
	 6SZyS8t1QossFetYrlxqHtjLxKJtAJgPSQ2cuHynXayyFQYza+LNOxregLYnH7lBl9U4T
	 FZ5Qfi/ZEcEZlGgpzKl8rz5mbJDKwA2lKk/gLP9fbAhLNdhojdH3tE7OslLy7v2i8Uk5w
	 m7SfhJPuKiGHG0kvn/luegr5x6QDgWKz2Ia4JT0FZroRam29JEF3hVA8NZzRzKJ7PvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=0uPJ3diw;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35EDC606A31C
	for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 20:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35EDC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=0uPJ3diw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1795982838; x=1796242038;
	bh=5SSWVNuNS3Stx8l60lK/j1QsCO9uwKKJxU0qkBSiWvQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=0uPJ3diw1eofYQDObjRnT8SxIl2ImLwceTblBBi2hrM4jpZ2tCF5FnYDfsUnCzHFK
	 w5vxSlAoJedcyiv1QYhHPMToGuOBYTnNI/2gP0YNddE9VUaosbCZz+tf20oogMQLdd
	 LACoA42hsGGYrwwM/VBV1+iAeB3TaHRQ4MvCxYifAIPw4SzI6TgH4umn9pyJqr3ze6
	 DR5KE3N/dCX4v6wHjtrd/P1TYPZxm1oD/rVcKzY7zx5OGbDLabdF95tiaaOTz6w87q
	 15dzwDchdYXI3WlbB5WazvRNAZM4sfMZzMUxr1TkHvisAhdhrHTMpkv7Gd3CAAFgNL
	 Pd2Bj5yWvuMuQ==
Date: Sun, 29 Nov 2026 20:07:13 +0000
To: yukuai@fygo.io
From: Miroslav Cimerman <mc@raidlab.org>
Cc: Song Liu <song@kernel.org>, Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, NeilBrown <neil@brown.name>, Mariusz Tkaczyk <mtkaczyk@kernel.org>, Kenta Akagi <k@mgml.me>, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/8] md/raid1,raid10: fix writes acknowledged before a failure is recorded
Message-ID: <2eTQR-lfskBqZ4Fi9JExtJWMv1IIOMR2cWzDoMGCWWB7ev4pmP339Dn0ZFQ9PCvjGxwkKVcwNI8YqfleLqF0jGuqA1Y2fgDBzLsuzsqIZ1I=@raidlab.org>
In-Reply-To: <c3fedce6-7321-46cd-b3a8-e669894d05d0@fygo.io>
References: <20261127003231.1180197-1-mc@raidlab.org> <c3fedce6-7321-46cd-b3a8-e669894d05d0@fygo.io>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 55394af14c24431fc1361581b600ecdff983c7e1
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Kuai,

yu kuai <yukuai@fygo.io> wrote:

> I don't think we should take this series for now. Device can fail at any =
time,
> we should not complicate already complex error paths for extreme cases wi=
th little
> benefit, specially no demonstrated correctness problem.
>
> Please separate actual bugs and keep the fixes minimal.

OK, I will drop patches 3 to 8 for now, and send patch 2 together with
standalone fixes for the Sashiko findings and some additional bug
fixes.

Some answers to your questions regarding the other patches:

3/8: You are right that the check after the wait does not close the
     window. But I thought that an application that relies on the
     return code of the write could notice the failure earlier in the
     cases that the check catches.

4/8: The write completes with success although no working device has
     its data. Same motivation as 3/8: with the patch the application
     gets the error from the write, not later from a read.

5-8/8: Each closes a window in which a write completes before md
       records a failed device. If the array also loses another device
       or power inside that window, reads can return the old data
       although the write completed with success. These patches prevent
       that.

Would you like me to send patch 1 as a standalone patch? It prevents a
silent data loss: after a restart both disks assemble as in sync, and
reads return the old data of a write that completed with success.

Miroslav
