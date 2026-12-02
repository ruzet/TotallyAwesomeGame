extends Node2D

func Tag(Receiver: Player, Giver: Player):
	print("Tag! Player " + str(Giver.PlayerID) + " tagged Player " + str(Receiver.PlayerID) + "!")
